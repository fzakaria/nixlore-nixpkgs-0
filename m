From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: enable parallel building
Date: Sat, 09 May 2026 07:18:28 +0000
Message-ID: <518296.patch.f61ec2773ff5@nixpkgs.nixlore.dev>
In-Reply-To: <518296@nixpkgs.nixlore.dev>
References: <518296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518296/commits/f61ec2773ff5d21158b81109c6072a8d3f522c1d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j8.
---
 pkgs/by-name/xd/xdp-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdp-tools/package.nix b/pkgs/by-name/xd/xdp-tools/package.nix
index 55284f9c2bab..1e5e8067a0a0 100644
--- a/pkgs/by-name/xd/xdp-tools/package.nix
+++ b/pkgs/by-name/xd/xdp-tools/package.nix
@@ -74,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     "LIBDIR=$(lib)/lib"
   ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     # Note that even the static libxdp would refer to BPF_OBJECT_DIR ?=$(LIBDIR)/bpf
     rm "$lib"/lib/*.a
