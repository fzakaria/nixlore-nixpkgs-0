From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 27 Sep 2026 12:48:43 +0000
Message-ID: <541813.c5855962572@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5855962572
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I configure my navidrome agents like this and I noticed that audiomuse plugin is missing `bundleName`.
> 
> ```nix
> Agents = builtins.concatStringsSep "," [
>   audiomuseai.bundleName
>   apple-music.bundleName
>   "lastfm"
>   "listenbrainz"
> ];
> ```
> 
>  ```shell
>  error: attribute 'bundleName' missing
>  at /etc/nixos/services/navidrome.nix:25:9:
>      24|       Agents = builtins.concatStringsSep "," [
>      25|         audiomuseai.bundleName
>        |         ^
>      26|         apple-music.bundleName
> ```

Not all have a bundle name. See how the package is built and use the same null check. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/na/navidrome/package.nix#L88
