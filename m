From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2025.9.10 -> 2025.10.7
Date: Sun, 12 Oct 2025 08:39:52 +0000
Message-ID: <451269.patch.f1fa1a06009b@nixpkgs.nixlore.dev>
In-Reply-To: <451269@nixpkgs.nixlore.dev>
References: <451269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451269/commits/f1fa1a06009b45405b203e64776d4e0f748163ab
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index c4277fb80ac9..222094e290ba 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -10,6 +10,7 @@
   direnv,
   git,
   pkg-config,
+  cmake,
   openssl,
   cacert,
   usage,
@@ -21,20 +22,22 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2025.9.10";
+  version = "2025.10.7";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-CPi0scFKv8+K/s7wh6cdURyzKA3frSPf59kq6Y2XDV0=";
+    hash = "sha256-Ccc2kYQa0LkLKuQEV4bOSbMU/IHkUVQdtSVmiCSWeyc=";
   };
 
-  cargoHash = "sha256-lbSGcnkiJYTI0VyUskxH+sxAUr+loI2mhyWaK/DgMN8=";
+  cargoHash = "sha256-/wv7moY3Ix0+Kxk8gI7fsaeX6O5oB1H/ugUBaBHyTSw=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    cmake
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [ openssl ];
