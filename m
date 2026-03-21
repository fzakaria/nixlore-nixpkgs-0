From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:14:58 +0000
Message-ID: <501400.rc2970144397@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970144397
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7631,7 +7631,7 @@ with pkgs;
>      graphviz = graphviz-nox;
>    };
>  
> -  webkitgtk_6_0 = callPackage ../development/libraries/webkitgtk {
> +  webkitgtk_6_0 = callPackage ../development/libraries/webkit/webkitgtk.nix {
>      harfbuzz = harfbuzzFull;

Since `common.nix` now takes `harfbuzzFull` directly, this override is silently swallowed by `...` and does nothing.


```suggestion
```
