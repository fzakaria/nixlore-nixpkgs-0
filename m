From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 14:55:54 +0000
Message-ID: <532737.rc3436779901@nixpkgs.nixlore.dev>
In-Reply-To: <532737.patch.88605c7d38ae@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev> <532737.patch.88605c7d38ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#discussion_r3436779901
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -265,7 +265,6 @@ let
>            providerLuaRc
>            packpathDirs
>            ;

suggestion: maybe keep these available through `passthru`

One more thought from @teto's compatibility concern: this removes `python3Env` / `rubyEnv` as public package attrs entirely, not only from the default disabled-provider case. If anyone is using those as an escape hatch, moving them to `passthru` should preserve that without putting them back into the derivation attrs.

I checked this shape locally earlier and default `.#neovim` still had no python/ruby env drvs in `nix derivation show`, while `neovim.python3Env` / `neovim.rubyEnv` remained available.

```diff
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
@@
         passthru = {
-          inherit providerLuaRc packpathDirs;
+          inherit
+            providerLuaRc
+            packpathDirs
+            python3Env
+            rubyEnv
+            ;
           unwrapped = neovim-unwrapped;
           initRc = neovimRcContent';
```
