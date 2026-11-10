From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] canokey-qemu: fix updateScript
Date: Tue, 10 Nov 2026 05:35:10 +0000
Message-ID: <585926.patch.9ff1e3ad6cc2@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/9ff1e3ad6cc210347f49ecf18395dafa6f5b2265
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ca/canokey-qemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index 78030234fc0c..fc6a097b5521 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     python3Packages.jinja2
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     homepage = "https://github.com/canokeys/canokey-qemu";
