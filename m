From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dconf: `strictDeps` & `__structuredAttrs`
Date: Wed, 10 Jun 2026 23:16:27 +0000
Message-ID: <530541.patch.69e163e571b7@nixpkgs.nixlore.dev>
In-Reply-To: <530541@nixpkgs.nixlore.dev>
References: <530541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530541/commits/69e163e571b7726e0bbf29bc383eeca6f8d23675
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change
---
 pkgs/by-name/dc/dconf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index dcef677247bd..1396fe83303a 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dconf";
   version = "0.49.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "lib"
