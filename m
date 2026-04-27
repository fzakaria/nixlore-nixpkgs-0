From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snouty: use nextest
Date: Mon, 27 Apr 2026 21:21:10 +0000
Message-ID: <514205.patch.ff9090588e12@nixpkgs.nixlore.dev>
In-Reply-To: <514205@nixpkgs.nixlore.dev>
References: <514205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514205/commits/ff9090588e12d6a241fa5cce2c7c71f796a298fc
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's much faster.
---
 pkgs/by-name/sn/snouty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 97f69a35f265..7a0a158eee2f 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -41,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh $releaseDir/build/snouty-*/out/_snouty
   '';
 
+  useNextest = true;
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     podman
