From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: add man to inputs to avoid command not found messages during build
Date: Mon, 20 Oct 2025 22:03:27 +0000
Message-ID: <454009.patch.f5591f5353bb@nixpkgs.nixlore.dev>
In-Reply-To: <454009@nixpkgs.nixlore.dev>
References: <454009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454009/commits/f5591f5353bb886ce5f40813e5cdc213b2d9abf4
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't result in any difference to the man pages, but since upstream's build
process assumes it's there, we might as well.
---
 pkgs/by-name/po/podman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 19ec18e3dbab..3ac90e98b957 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -13,6 +13,7 @@
   libselinux,
   systemd,
   go-md2man,
+  man,
   nixosTests,
   python3,
   makeWrapper,
@@ -106,6 +107,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     pkg-config
     go-md2man
+    man
     installShellFiles
     makeWrapper
     python3
