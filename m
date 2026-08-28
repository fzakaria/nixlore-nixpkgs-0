From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/82] futility: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:19 +0000
Message-ID: <557451.patch.e78e07e06158@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/e78e07e06158e59963420353cf1a2e14be5952a5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344147650
---
 pkgs/by-name/fu/futility/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fu/futility/package.nix b/pkgs/by-name/fu/futility/package.nix
index 41416f226c2d..061c0ac54249 100644
--- a/pkgs/by-name/fu/futility/package.nix
+++ b/pkgs/by-name/fu/futility/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
     nss
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   postPatch = ''
     patchShebangs ./scripts
     substituteInPlace ./scripts/getversion.sh \
