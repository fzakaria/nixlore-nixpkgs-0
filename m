From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] osmo-bts: disable ortp, make optional
Date: Sun, 08 Nov 2026 14:43:59 +0000
Message-ID: <584964.patch.a0a32ff715ca@nixpkgs.nixlore.dev>
In-Reply-To: <584964@nixpkgs.nixlore.dev>
References: <584964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584964/commits/a0a32ff715ca6b8354b74a89fc2d41139487ca0d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ortp is considered a legacy option
---
 pkgs/by-name/os/osmo-bts/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/os/osmo-bts/package.nix b/pkgs/by-name/os/osmo-bts/package.nix
index 4c7160a010b9..c73460507674 100644
--- a/pkgs/by-name/os/osmo-bts/package.nix
+++ b/pkgs/by-name/os/osmo-bts/package.nix
@@ -7,6 +7,7 @@
   libosmocore,
   libosmoabis,
   libosmo-netif,
+  enableOrtp ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     libosmo-netif
   ];
 
+  configureFlags = lib.optional (!enableOrtp) "--disable-ortp";
+
   enableParallelBuilding = true;
 
   meta = {
