From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/spacecookie: fix
Date: Tue, 08 Sep 2026 14:39:07 +0000
Message-ID: <561289.patch.5cf0ac0bd1fd@nixpkgs.nixlore.dev>
In-Reply-To: <561289@nixpkgs.nixlore.dev>
References: <561289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561289/commits/5cf0ac0bd1fd5960c958847f28488ff0660af6fc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.1.0.1 contained a fix that terminated responses with the
lastlinse pattern, i.e. a single `.` at the end of the response.

The test compensates for this by stripping it from the response before
sorting the directory entries.

See https://github.com/sternenseemann/spacecookie/releases/tag/1.1.0.1
---
 nixos/tests/spacecookie.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/spacecookie.nix b/nixos/tests/spacecookie.nix
index 79d348e33ff3..5e7de52e747e 100644
--- a/nixos/tests/spacecookie.nix
+++ b/nixos/tests/spacecookie.nix
@@ -47,8 +47,10 @@ in
     # sanity check on the directory listing: we serve a directory and a file
     # via gopher, so the directory listing should have exactly two entries,
     # one with gopher file type 0 (file) and one with file type 1 (directory).
+    # note that the menu is CRLF-terminated and ends with a "." line
+    # which is not a directory entry, but the end of the response.
     dirResponse = ${gopherClient}.succeed("curl -f -s gopher://${gopherHost}")
-    dirEntries = [l[0] for l in dirResponse.split("\n") if len(l) > 0]
+    dirEntries = [l[0] for l in dirResponse.split("\r\n") if len(l) > 0 and l != "."]
     dirEntries.sort()
 
     if not (["0", "1"] == dirEntries):
