From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Sat, 12 Sep 2026 19:28:51 +0000
Message-ID: <539326.c5648171666@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-5648171666
X-GitHub-Login: JCapucho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've converted the code provided in https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-5076865228 to directly patch the `steel` and `steel-language-server` packages:

```patch
diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
index a00a1467e78e..63039d810907 100644
--- a/pkgs/by-name/st/steel-language-server/package.nix
+++ b/pkgs/by-name/st/steel-language-server/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   postFixup = ''
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "${steel}/lib/steel"
+    wrapProgram $out/bin/steel-language-server --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs"
   '';
 
   meta = steel.meta // {
diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index a4a2417564f2..624ffa56206c 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -90,10 +90,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/steel --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/forge --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/cargo-steel-lib --set-default STEEL_HOME "$out/lib/steel"
+    wrapProgram $out/bin/steel --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs"
+    wrapProgram $out/bin/steel-language-server --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs"
+    wrapProgram $out/bin/forge --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs"
+    wrapProgram $out/bin/cargo-steel-lib --prefix STEEL_SEARCH_PATHS : "$out/lib/steel/cogs"
   '';
 
   env = {
```

I've tested with the steel REPL and I'm able to import both from the standard library and from packages installed with forge, which also works without modification (previously I had to set the `STEEL_HOME` variable to outside the nix store). I also tested with the `steelix` package and everything seems to be working including the `steel-language-server`.

This fixes the issues discussed in the PR description while also maintaining the package complete. I don't know if I should open a new PR with these changes or if the original author wants to instead incorporate these changes into this PR.
