From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: disable zblas3 test on i686
Date: Wed, 24 Jun 2026 08:24:44 +0000
Message-ID: <534853.patch.1c4e2b917fdf@nixpkgs.nixlore.dev>
In-Reply-To: <534853@nixpkgs.nixlore.dev>
References: <534853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534853/commits/1c4e2b917fdfe02a72b03a13b3bd9705b6b23c45
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/openblas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 4acddd306b5f..5c50152677e0 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -273,6 +273,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Disables the test zblas3, which is very slow (>1h runtime) when building for i686
+  # https://github.com/NixOS/nixpkgs/issues/534670
+  preCheck = lib.optionalString (stdenv.hostPlatform.system == "i686-linux") ''
+    checkFlagsArray+=("ARGS=-E zblas3")
+  '';
+
   postInstall = ''
         # Provide headers in /include directly for compat with some consumers like flint
         (cd $dev/include && ln -sf openblas/*.h .)
