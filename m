From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Tue, 28 Jul 2026 21:26:38 +0000
Message-ID: <541813.rc3669297617@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3669098345@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3669098345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3669297617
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

so I could do the opposite and only get the bundleName here since the derivation is symlinked it doesn't really matter what the destination's filename is just the symlink [to be validated].
