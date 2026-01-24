From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: do not export non-existent `hasFile`
Date: Sat, 24 Jan 2026 08:43:48 +0000
Message-ID: <483299.patch.e43400c7a312@nixpkgs.nixlore.dev>
In-Reply-To: <483299@nixpkgs.nixlore.dev>
References: <483299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483299/commits/e43400c7a3128b032fae4b648b0fe511cf29f2d3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hasFile` does not exist at least in `nix-2.32`. I
suspect it was a typo of a nearby `hashFile`.

Noticed as an eval failure:

    nix-repl> lib.hasFile
    error:
       … while evaluating the attribute 'hasFile'
         at lib/default.nix:113:9:
          112|         hashString
          113|         hasFile
             |         ^
          114|         parseDrvName

       error: attribute 'hasFile' missing
       at lib/default.nix:113:9:
          112|         hashString
          113|         hasFile
             |         ^
          114|         parseDrvName
       Did you mean hashFile?
---
 lib/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 1bfd5b9ac8b1..7d074084e0dd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -110,7 +110,6 @@ let
         hasContext
         convertHash
         hashString
-        hasFile
         parseDrvName
         placeholder
         fromJSON
