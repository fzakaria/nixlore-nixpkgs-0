From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: disable flaky test on Darwin
Date: Fri, 20 Nov 2026 21:48:39 +0000
Message-ID: <591021.patch.ab768d8a903a@nixpkgs.nixlore.dev>
In-Reply-To: <591021@nixpkgs.nixlore.dev>
References: <591021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591021/commits/ab768d8a903a9886951c4d3453c7716bdb855465
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headroom/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index f6f4290315f3..f823b75254b8 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -302,6 +302,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_doctor_endpoint_probe_reports_vendor"
     "test_websocket_context_trusts_corporate_root"
 
+    # tests/test_storage_backends.py: 1/15 disabled
+    # Flaky on Darwin: sqlite3.OperationalError "attempt to write a readonly database".
+    "test_create_storage_builtin_entrypoint_and_fallback"
+
     # tests/test_proxy_uds.py: 11/24 disabled
     # Darwin has a 104-byte UNIX socket path limit, which Nix's pytest temporary-directory paths exceed.
     "test_prepare_accepts_a_sticky_world_writable_parent"
