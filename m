From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] onboard: aspellWithDicts -> aspell.withDicts
Date: Sat, 20 Sep 2025 19:53:54 +0000
Message-ID: <444755.patch.ac2a7301cb64@nixpkgs.nixlore.dev>
In-Reply-To: <444755@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755/commits/ac2a7301cb64340ecaf138bbd43e8006d8ce38e9
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index e2169cde465d..f4594ea2978f 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   lib,
   replaceVars,
-  aspellWithDicts,
+  aspell,
   at-spi2-core ? null,
   atspiSupport ? true,
   bash,
@@ -110,7 +110,7 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs = [
     # for Onboard.SpellChecker.aspell_cmd doctests
-    (aspellWithDicts (dicts: with dicts; [ en ]))
+    (aspell.withDicts (dicts: [ dicts.en ]))
 
     # for Onboard.SpellChecker.hunspell_cmd doctests
     customHunspell
