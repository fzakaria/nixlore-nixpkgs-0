From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weblate: add patch for pre-2026.8 migration failing
Date: Tue, 22 Sep 2026 17:35:24 +0000
Message-ID: <565943.patch.acae6126e0c8@nixpkgs.nixlore.dev>
In-Reply-To: <565943@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943/commits/acae6126e0c8be42efa0c54bcb01d6f6b0922e20
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index ba399005d446..fd826bca0ec9 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -10,6 +10,7 @@
   redisTestHook,
   fontconfig,
   nixosTests,
+  fetchpatch,
 
   # runtime inputs
   gitSVN,
@@ -62,6 +63,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
         '_cmd: ClassVar[str] = "${lib.getExe gitSVN}"'
   '';
 
+  patches = [
+    (fetchpatch {
+      name = "typing_improvement"; # a prerequisite for the fix_migration patch
+      url = "https://github.com/WeblateOrg/weblate/commit/df5aa0fd19287feb035eaf02323c72bcce92d1ad.patch";
+      hash = "sha256-oOxCD5/g2XPwXtOKHHiiKV9caITxfoiWTzolwgwZobc=";
+    })
+    (fetchpatch {
+      name = "fix_migration"; # should be included in post-2026.9.1 release
+      url = "https://github.com/WeblateOrg/weblate/commit/7c4235779f89a421c7c6c24ee5bbbaa4f0ab50f1.patch";
+      excludes = [ "docs/changes.rst" ]; # incompatible change
+      hash = "sha256-V8HyeBALZ8HaXHmhC8PK8ktB4osf9za+FH7dFLI3xis=";
+    })
+  ];
+
   build-system = with python3Packages; [ setuptools ];
 
   nativeBuildInputs = [ gettext ];
