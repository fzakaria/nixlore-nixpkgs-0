From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] microcad: add passthru.updateScript
Date: Sat, 12 Sep 2026 07:06:09 +0000
Message-ID: <562497.patch.18bd80fc0232@nixpkgs.nixlore.dev>
In-Reply-To: <562497@nixpkgs.nixlore.dev>
References: <562497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562497/commits/18bd80fc0232a1e625339031c126e476ddb81625
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index fcaab9f7cb93..b3e479536d7d 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -4,6 +4,7 @@
   fetchFromCodeberg,
   rustPlatform,
   wayland,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microcad";
@@ -29,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "microcad-lsp"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Description language for modeling parameterizable geometric objects";
     homepage = "https://microcad.xyz";
