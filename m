From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fontconfig: enable strictDeps
Date: Mon, 16 Nov 2026 13:18:16 +0000
Message-ID: <589008.patch.923b82950f01@nixpkgs.nixlore.dev>
In-Reply-To: <589008@nixpkgs.nixlore.dev>
References: <589008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589008/commits/923b82950f0169c7588ab55b318ca5bdb93b0775
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index cfd8168ca842..5a0bd5f49d12 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     expat
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     # Requires networking.
     sed -i '/check_PROGRAMS += test-crbug1004254/d' test/Makefile.am
