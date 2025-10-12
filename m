From: "nathan" <nathan0x28A@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrd: add bin directory and in it a symlink to the bin file (#451459)
Date: Sun, 12 Oct 2025 20:39:40 +0000
Message-ID: <451459.patch.a0a8ef2c2fd2@nixpkgs.nixlore.dev>
In-Reply-To: <451459@nixpkgs.nixlore.dev>
References: <451459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451459/commits/a0a8ef2c2fd2246d92f0f7c62e51ccf0aa848a94
X-GitHub-Login: nathan0x28A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index d716e7f3fa71..65f76dd6f47c 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -69,6 +69,9 @@ stdenv.mkDerivation rec {
     wrapProgram $out/opt/Tetrd/tetrd \
       --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath buildInputs}
 
+    mkdir -p $out/bin
+    ln -s $out/opt/Tetrd/tetrd $out/bin/tetrd
+
     runHook postInstall
   '';
 
