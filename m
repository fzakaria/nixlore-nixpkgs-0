From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geda: fix build with gcc 15
Date: Thu, 14 May 2026 17:38:00 +0000
Message-ID: <520159.patch.bf3aae019d05@nixpkgs.nixlore.dev>
In-Reply-To: <520159@nixpkgs.nixlore.dev>
References: <520159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520159/commits/bf3aae019d05cce1447990d9f7937c68f08b7ab3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/geda/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/electronics/geda/default.nix b/pkgs/applications/science/electronics/geda/default.nix
index b7d68cb99b38..50308e1d7080 100644
--- a/pkgs/applications/science/electronics/geda/default.nix
+++ b/pkgs/applications/science/electronics/geda/default.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
     "--without-libfam"
   ];
 
+  # gcc 15 C23 default breaks K&R () prototypes and errors on -Wincompatible-pointer-types
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeBuildInputs = [
     autoreconfHook
     groff
