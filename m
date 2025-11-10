From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-themes: split into sub packages, bump
Date: Mon, 10 Nov 2025 23:52:29 +0000
Message-ID: <455085.c3514384990@nixpkgs.nixlore.dev>
In-Reply-To: <455085@nixpkgs.nixlore.dev>
References: <455085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455085#issuecomment-3514384990
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. we can keep it in by-name
```
❯ rg recurseInto pkgs/top-level/all-packages.nix | rg by-name
  authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
  gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
  dprint-plugins = recurseIntoAttrs (callPackage ../by-name/dp/dprint/plugins { });
  hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
  reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
  valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
  ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
  isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
  yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
```
2. Does it work if one installs multiple themes?
3. Shall we keep the top-level `kitty-theme` package a symlinkJoin of all the constituent packages for compatibility?
