From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: deselect split-share tests broken by buildbox 1.4.32
Date: Thu, 03 Dec 2026 18:18:03 +0000
Message-ID: <597159.patch.12e46c0e7da0@nixpkgs.nixlore.dev>
In-Reply-To: <597159@nixpkgs.nixlore.dev>
References: <597159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597159/commits/12e46c0e7da0273d626f85d41200ee1ae0a286a0
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude <noreply@anthropic.com>
---
 nixos/tests/buildstream.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/buildstream.nix b/nixos/tests/buildstream.nix
index dc09fc58a6fc..7c5d538b730f 100644
--- a/nixos/tests/buildstream.nix
+++ b/nixos/tests/buildstream.nix
@@ -66,6 +66,24 @@ in
         + " /tmp/src/tests/internals/cascache.py"
     )
 
-    machine.succeed("cd /tmp/src && HOME=/root pytest")
+    # These two split-share tests (index + storage on separate casd
+    # instances) push blob data to the storage server and only the artifact
+    # reference to the index server. buildbox 1.4.32 added a new
+    # RaInstance::checkBlobs() call from FetchBlob/FetchDirectory
+    # (casd/buildboxcasd_rainstance.cpp) that walks every blob/directory an
+    # asset reference points to and verifies it's present in the *local*
+    # CAS, rejecting the fetch with "Missing N blobs" otherwise; 1.4.31 and
+    # earlier had no such check. tests/testutils/artifactshare.py's
+    # create_server() never wires the index-only casd to the storage share
+    # via `--cas-remote` (it always passes remote_cache_spec=None), so on
+    # 1.4.32+ this now-mandatory check can never pass for a split share:
+    # the index instance has no way to see blobs that only exist on
+    # storage. Confirmed by bisecting buildbox versions (1.4.26/.30/.31
+    # pass, 1.4.32 fails) and diffing the two tags' sources.
+    machine.succeed(
+        "cd /tmp/src && HOME=/root pytest"
+        + " --deselect tests/artifactcache/push.py::test_push_split"
+        + " --deselect tests/frontend/pull.py::test_pull_missing_blob_split_share"
+    )
   '';
 }
