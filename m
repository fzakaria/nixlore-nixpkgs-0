From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: expose JSON Schema describing configuration format
Date: Sun, 20 Sep 2026 11:22:12 +0000
Message-ID: <565211.patch.9d2f8439e23d@nixpkgs.nixlore.dev>
In-Reply-To: <565211@nixpkgs.nixlore.dev>
References: <565211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565211/commits/9d2f8439e23d40a96b0b2df54d6b538d94fa2425
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/pe/peertube/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index f84fc3996d9b..090a18e9fdc4 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -121,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv ./packages/server-commands/{dist,package.json} $out/packages/server-commands
     mv ./packages/transcription/{dist,package.json} $out/packages/transcription
     mv ./packages/typescript-utils/{dist,package.json} $out/packages/typescript-utils
+    mkdir -p $out/share
+    mv ./config/config-schema.json $out/share/config-schema.json
     mv ./{config,support,CREDITS.md,FAQ.md,LICENSE,README.md,package.json,pnpm-lock.yaml} $out
 
     # Remove broken symlinks in node_modules from workspace packages that aren't needed
