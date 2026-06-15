From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gawk: `__structuredAttrs` & `enableParallelBuilding`
Date: Mon, 15 Jun 2026 00:08:28 +0000
Message-ID: <531819.patch.d588d92eefc8@nixpkgs.nixlore.dev>
In-Reply-To: <531819@nixpkgs.nixlore.dev>
References: <531819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531819/commits/d588d92eefc8e6ca3f8dfe4a1eecafe8eaa03d77
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change.
---
 pkgs/tools/text/gawk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 210c78f909c7..955c6b8d892f 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -49,7 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!interactive) "man";
 
+  __structuredAttrs = true;
   strictDeps = true;
+  enableParallelBuilding = true;
 
   # no-pma fix
   nativeBuildInputs = [
