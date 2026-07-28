From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Tue, 28 Jul 2026 21:11:16 +0000
Message-ID: <541813.rc3669214101@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3669098345@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3669098345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3669214101
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -83,7 +83,7 @@ buildGoModule (finalAttrs: {
>    postInstall = ''
>      mkdir -p $out/share/plugins/
>      ${lib.concatMapStringsSep "\n" (plugin: ''
> -      ln -s ${plugin}/share/${plugin.pname}.ndp $out/share/plugins/
> +      ln -s ${plugin}/share/${plugin.bundleName or plugin.pname}.ndp $out/share/plugins/

we ran into a compatibility issue with `@staticdev` who had an external plugin that didn't have bundleName so it broke his config. I also am using a branch for the https://github.com/NixOS/nixpkgs/pull/541800 which doesn't have bundleName so that broke on my local host as well.
