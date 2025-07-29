From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 20:31:57 +0000
Message-ID: <429400.rc2240945523@nixpkgs.nixlore.dev>
In-Reply-To: <429400.rc2240599661@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.rc2240599661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2240945523
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  name = "libgnunetchat";
> +  version = "0.5.3";
> +
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/libgnunetchat.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DhXPYa8ya9cEbwa4btQTrpjfoTGhzBInWXXH4gmDAQw=";
> +  };

> A tarball weighs much less than a git clone

By default, `fetchgit` does not do a [deepClone](https://github.com/NixOS/nixpkgs/blob/952beb58130ee455c8bcb712b9e5e8cbecec2b10/pkgs/build-support/fetchgit/default.nix#L32), so only the tag is fetched and the result is the same as fetching the tarball:
```nix
# default.nix
{
  pkgs ? import <nixpkgs> { },
}:
{
  tarball = fetchTarball {
    url = "https://git.gnunet.org/messenger-cli.git/snapshot/messenger-cli-0.3.1.tar.gz";
    sha256 = "sha256:0b35gfpnyjx6kxniaan9msm7yz6d8dnfnmd5frsr44aphvfg51ph";
  };
  git-clone =
    (pkgs.fetchgit {
      url = "https://git.gnunet.org/messenger-cli.git";
      tag = "v0.3.1";
      hash = "sha256-8Iby3IZXEZJ1dqVV62xDzXx/qq7JKhVtn6ZLb697ZSw=";
    }).outPath;
}
```
```shellSession
$ du -sh $(nix-instantiate --eval -A git-clone --raw)
208K	/nix/store/nbbx794w7sb4vm7bbjq2zackjmifa0v0-messenger-cli
$ du -sh $(nix-instantiate --eval -A tarball --raw)
208K	/nix/store/4x872ji43mhh0bl68hv7x9m8i60yfd35-source
```
