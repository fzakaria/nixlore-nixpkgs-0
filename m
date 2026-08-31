From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spnavcfg: add `libx11` to build inputs
Date: Mon, 31 Aug 2026 16:18:55 +0000
Message-ID: <558462.patch.aaca900a3f9e@nixpkgs.nixlore.dev>
In-Reply-To: <558462@nixpkgs.nixlore.dev>
References: <558462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558462/commits/aaca900a3f9e2ac069791b1b1c7e13c4db1a316c
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* missing header file prevented successful build on darwin system

Resolves: #558459
---
 pkgs/by-name/sp/spnavcfg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spnavcfg/package.nix b/pkgs/by-name/sp/spnavcfg/package.nix
index 5df968215be0..de62b1e22831 100644
--- a/pkgs/by-name/sp/spnavcfg/package.nix
+++ b/pkgs/by-name/sp/spnavcfg/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libspnav,
   qt6,
+  libx11,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libx11
   ];
 
   buildInputs = [
