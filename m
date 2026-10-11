From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] riscv-pk: 1.0.0-unstable-2024-10-09 -> 1.0.0-unstable-2025-09-19
Date: Sun, 11 Oct 2026 12:45:06 +0000
Message-ID: <572799.patch.9f66acd2206c@nixpkgs.nixlore.dev>
In-Reply-To: <572799@nixpkgs.nixlore.dev>
References: <572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572799/commits/9f66acd2206c63e60aec52da523a7aaadbbd69cf
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riscv-pk/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ri/riscv-pk/package.nix b/pkgs/by-name/ri/riscv-pk/package.nix
index 595c16a7f379..55245828f7b7 100644
--- a/pkgs/by-name/ri/riscv-pk/package.nix
+++ b/pkgs/by-name/ri/riscv-pk/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "riscv-pk";
-  version = "1.0.0-unstable-2024-10-09";
+  version = "1.0.0-unstable-2025-09-19";
 
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "riscv-pk";
-    rev = "abadfdc507d5a75b6272dc360e70a80a510c758a";
-    sha256 = "sha256-02qcj0TAs7g4CSorWWbUzouS6mNthUOSdeocibw5g2A=";
+    rev = "9c61d29846d8521d9487a57739330f9682d5b542";
+    sha256 = "sha256-jYva0aIom809y02WgEYEdeqMMjh5DcvoFVzF3nyHqkw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -30,13 +30,9 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "all" ];
 
-  # pk by default installs things in $out/$target_prefix/{bin,include,lib},
-  # we want to remove the target prefix directory hierarchy
-  postInstall = ''
-    mv $out/* $out/.cleanup
-    mv $out/.cleanup/* $out
-    rmdir $out/.cleanup
-  '';
+  # pk installs into $out/$host_alias, which is empty on native builds
+  installFlags = [ "INSTALLDIR=${placeholder "out"}" ];
+
 
   meta = {
     description = "RISC-V Proxy Kernel and Bootloader";
