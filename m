From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logrotate: Enable tests
Date: Wed, 05 Nov 2025 22:32:43 +0000
Message-ID: <458969.patch.1b8040473100@nixpkgs.nixlore.dev>
In-Reply-To: <458969@nixpkgs.nixlore.dev>
References: <458969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458969/commits/1b80404731003c35c0fa217f000b0f9fc3e453d6
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logrotate/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lo/logrotate/package.nix b/pkgs/by-name/lo/logrotate/package.nix
index 3f454af211ab..9db688ab8ac1 100644
--- a/pkgs/by-name/lo/logrotate/package.nix
+++ b/pkgs/by-name/lo/logrotate/package.nix
@@ -7,6 +7,7 @@
   autoreconfHook,
   aclSupport ? stdenv.hostPlatform.isLinux,
   acl,
+  coreutils,
   nixosTests,
 }:
 
@@ -30,6 +31,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ popt ] ++ lib.optionals aclSupport [ acl ];
 
+  preCheck = ''
+    sed -i 's#/bin/date#${lib.getExe' coreutils "date"}#' test/*.sh
+    # Skip this test because it depends on a working root user, which we don't have in the sandbox
+    # Exiting with 77 signals that the test is skipped, and we only place it on line 2 because the shebang is on line 1
+    sed -i '2iexit 77' test/test-0110.sh
+  '';
+  doCheck = true;
+
   passthru.tests = {
     nixos-logrotate = nixosTests.logrotate;
   };
