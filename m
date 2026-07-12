From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libnfs: split `dev` output
Date: Sun, 12 Jul 2026 14:17:27 +0000
Message-ID: <541055.patch.02c1c1f4ee9b@nixpkgs.nixlore.dev>
In-Reply-To: <541055@nixpkgs.nixlore.dev>
References: <541055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541055/commits/02c1c1f4ee9b8c603cd6f1cd973493051ac02628
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
out: 872K -> 492K
dev: 0 -> 384K
---
 pkgs/by-name/li/libnfs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
index 2a874dfab438..3b7a7c7bb4cb 100644
--- a/pkgs/by-name/li/libnfs/package.nix
+++ b/pkgs/by-name/li/libnfs/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   enableParallelBuilding = true;
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     description = "NFS client library";
     homepage = "https://github.com/sahlberg/libnfs";
