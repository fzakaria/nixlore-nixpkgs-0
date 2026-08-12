From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: support darwin
Date: Wed, 12 Aug 2026 18:05:33 +0000
Message-ID: <551013.rc3769055582@nixpkgs.nixlore.dev>
In-Reply-To: <551013.patch.55db1790c98b@nixpkgs.nixlore.dev>
References: <551013@nixpkgs.nixlore.dev> <551013.patch.55db1790c98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551013#discussion_r3769055582
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
> @@ -98,18 +102,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      flac
> +      libogg
> +      libvorbis
> +      libopus
> +      libmpg123
> +      libjack2
> +    ]
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```

See #518407.
