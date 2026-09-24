From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlPackages.tsja: enable strictDeps and __structuredAttrs
Date: Thu, 24 Sep 2026 18:50:31 +0000
Message-ID: <566600.patch.3cd64f8ce9de@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600/commits/3cd64f8ce9de42d81ce74553a4db2f793511b157
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/tsja.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
index 1610f414f038..141d7652fa03 100644
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsja.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tsja.c --replace-fail /usr/local/lib/mecab ${mecab}/lib/mecab
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     mecab
     postgresql
