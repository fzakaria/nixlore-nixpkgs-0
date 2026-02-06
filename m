From: "Jonathan Troyer" <15098499+JonathanTroyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: fix extraCss store paths written as literal text
Date: Fri, 06 Feb 2026 22:18:41 +0000
Message-ID: <487771.patch.abd94905b5a2@nixpkgs.nixlore.dev>
In-Reply-To: <487771@nixpkgs.nixlore.dev>
References: <487771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487771/commits/abd94905b5a26111f13c1ee46483ee02218769b1
X-GitHub-Login: JonathanTroyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.isPath only matches Nix path literals, not strings containing
store paths. When extraCss is set to a derivation's outPath (a string
like "/nix/store/..."), the condition falls through to the `text`
branch, writing the store path as literal CSS content instead of using
it as a file source.

Add lib.isStorePath to the condition so string store paths are
correctly handled via `source`.

Ref: https://github.com/nix-community/stylix/issues/2190
---
 nixos/modules/programs/regreet.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 151ad3a623ca..800642e2087a 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -159,7 +159,10 @@ in
 
     environment.etc = {
       "greetd/regreet.css" =
-        if lib.isPath cfg.extraCss then { source = cfg.extraCss; } else { text = cfg.extraCss; };
+        if lib.isPath cfg.extraCss || lib.isStorePath cfg.extraCss then
+          { source = cfg.extraCss; }
+        else
+          { text = cfg.extraCss; };
 
       "greetd/regreet.toml".source =
         if lib.isPath cfg.settings then
