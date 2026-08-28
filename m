From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/82] spice-vdagent: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:18 +0000
Message-ID: <557451.patch.b50f76ac403d@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/b50f76ac403dad1ba3c171a1ca8fefe5cb32fbe9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344209099
---
 pkgs/by-name/sp/spice-vdagent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 7c7633f86f2c..48ca54f12f46 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     systemd
   ];
 
+  # fix build w/ glibc-2.44
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   meta = {
     description = "Enhanced SPICE integration for linux QEMU guest";
     longDescription = ''
