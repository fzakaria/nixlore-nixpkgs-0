From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv: disable checks on darwin
Date: Fri, 24 Apr 2026 13:51:37 +0000
Message-ID: <513081.patch.439c8eb135f7@nixpkgs.nixlore.dev>
In-Reply-To: <513081@nixpkgs.nixlore.dev>
References: <513081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513081/commits/439c8eb135f788250f8a1d0062fa049cac87ab79
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 096de4eec6a5..a161129cad6e 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -44,6 +44,9 @@ buildGoModule (finalAttrs: {
     make install PREFIX=$out
   '';
 
+  # https://github.com/NixOS/nixpkgs/issues/208951
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     fish
     zsh
