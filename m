From: "Angelo Bulfone" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubo: add shell completions
Date: Thu, 26 Feb 2026 22:15:40 +0000
Message-ID: <494496.patch.9d0c880cb3c0@nixpkgs.nixlore.dev>
In-Reply-To: <494496@nixpkgs.nixlore.dev>
References: <494496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494496/commits/9d0c880cb3c00ccc7c792efa8acb0a2c2d14e4c8
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubo/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ku/kubo/package.nix b/pkgs/by-name/ku/kubo/package.nix
index 67780689e95a..6f3265922f2d 100644
--- a/pkgs/by-name/ku/kubo/package.nix
+++ b/pkgs/by-name/ku/kubo/package.nix
@@ -3,7 +3,9 @@
   buildGoModule,
   fetchurl,
   nixosTests,
+  stdenv,
   callPackage,
+  installShellFiles,
 }:
 
 buildGoModule rec {
@@ -44,6 +46,8 @@ buildGoModule rec {
     "systemd_unit_hardened"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postPatch = ''
     substituteInPlace 'misc/systemd/ipfs.service' \
       --replace-fail '/usr/local/bin/ipfs' "$out/bin/ipfs"
@@ -59,6 +63,12 @@ buildGoModule rec {
     install --mode=444 -D 'misc/systemd/ipfs-api.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-api.socket"
     install --mode=444 -D 'misc/systemd/ipfs-gateway.socket' "$systemd_unit_hardened/etc/systemd/system/ipfs-gateway.socket"
     install --mode=444 -D 'misc/systemd/ipfs-hardened.service' "$systemd_unit_hardened/etc/systemd/system/ipfs.service"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ipfs \
+      --bash <($out/bin/ipfs commands completion bash) \
+      --fish <($out/bin/ipfs commands completion fish) \
+      --zsh <($out/bin/ipfs commands completion zsh)
   '';
 
   meta = {
