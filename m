From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pam: enable tests
Date: Mon, 23 Nov 2026 18:56:35 +0000
Message-ID: <592215.patch.eaa24a9b10d7@nixpkgs.nixlore.dev>
In-Reply-To: <592215@nixpkgs.nixlore.dev>
References: <592215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592215/commits/eaa24a9b10d730ef5be38630258364caea81bb91
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index f8500bfac010..c7a34b700783 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -130,7 +130,21 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput etc/security/namespace.init $scripts
   '';
 
-  doCheck = false; # fails
+  doCheck = true;
+  disabledTests = [
+    "tst-pam_start"
+    "tst-pam_end"
+    "tst-pam_fail_delay"
+    "tst-pam_get_item"
+    "tst-pam_set_item"
+    "tst-pam_get_data"
+    "tst-pam_set_data"
+    "tst-pam_get_user"
+    "tst-pam_getenvlist"
+
+    # this takes a few seconds while all other tests are very quick, therefore let's just skip it
+    "tst-pam_faillock-retval"
+  ];
 
   outputChecks.out.disallowedRequisites = [
     bash
