From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] postgresql: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:32 +0000
Message-ID: <568700.patch.d555ad3551bd@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/d555ad3551bd4d219e23ab4a8866677b8ce63201
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 8332f4d4e2de..14a3108fee6c 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -594,5 +594,7 @@ stdenv'.mkDerivation (finalAttrs: {
       # the ability to load shared modules at runtime, but dlopen() is stubbed out in static
       # musl builds. The important part is, that the separate libpq package builds in pkgsStatic.
       || stdenv.hostPlatform.isStatic;
+
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "postgresql" finalAttrs.version;
   };
 })
