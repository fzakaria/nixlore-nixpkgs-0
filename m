From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virter: add dnsmasq to PATH
Date: Sat, 04 Oct 2025 18:15:17 +0000
Message-ID: <448588.patch.8e88a6a10edb@nixpkgs.nixlore.dev>
In-Reply-To: <448588@nixpkgs.nixlore.dev>
References: <448588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448588/commits/8e88a6a10edb3c0a84f6c5e3448ac87955609b64
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/LINBIT/virter#dhcp-leases
---
 pkgs/by-name/vi/virter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
index 36875efeb9b7..dc51dafaa370 100644
--- a/pkgs/by-name/vi/virter/package.nix
+++ b/pkgs/by-name/vi/virter/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  dnsmasq,
+  makeWrapper,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -25,6 +27,13 @@ buildGoModule rec {
     "-X github.com/LINBIT/virter/cmd.githash=builtByNix"
   ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/virter \
+      --prefix PATH ":" ${lib.makeBinPath [ dnsmasq ]}
+  '';
+
   # requires network access
   doCheck = false;
 
