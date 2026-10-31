From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libselinux: add Python build frontend for bindings
Date: Sat, 31 Oct 2026 15:49:20 +0000
Message-ID: <581448.patch.82aa49b53e33@nixpkgs.nixlore.dev>
In-Reply-To: <581448@nixpkgs.nixlore.dev>
References: <581448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581448/commits/82aa49b53e338c0a0eff6fe5f6195df586b93d36
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3.11, the pywrap target invokes python -m build --no-isolation. Include the build frontend alongside the existing wheel build dependencies.

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/li/libselinux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 3a652d210862..626bde10a4ba 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ]
   ++ lib.optionals enablePython [
+    python3Packages.build
     python3Packages.pip
     python3Packages.setuptools
     python3Packages.wheel
