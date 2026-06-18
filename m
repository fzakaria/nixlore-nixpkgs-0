From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 13:26:06 +0000
Message-ID: <532737.rc3436126922@nixpkgs.nixlore.dev>
In-Reply-To: <532737.patch.88605c7d38ae@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev> <532737.patch.88605c7d38ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#discussion_r3436126922
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -265,7 +265,6 @@ let
>            providerLuaRc
>            packpathDirs
>            ;

issue: this still breaks `withRuby = true`

Thanks, that makes sense re: derivation inputs vs runtime closure. One wrinkle: after this line is removed, `providerLuaRc` still uses `${finalAttrs.rubyEnv}/bin/neovim-ruby-host`, so forcing a ruby-enabled wrapper gives `attribute 'rubyEnv' missing`.

Smallest fix is to keep `rubyEnv` in attrs:

```suggestion
          rubyEnv
          ;
```

If the goal is to keep both envs out of derivation attrs, I think this is the proper fix instead:

```diff
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
@@
-            (genProviderCommand "ruby" finalAttrs.withRuby "${finalAttrs.rubyEnv}/bin/neovim-ruby-host")
+            (genProviderCommand "ruby" finalAttrs.withRuby "${rubyEnv}/bin/neovim-ruby-host")
```
