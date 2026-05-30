From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 17:33:16 +0000
Message-ID: <461881.rc3329074956@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329074956
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    hash = "sha256-TvVOjkUobYJD9itQYueELJX3wmecvEdCbJ0FinW2mL4=";
> +  };
> +
> +  /*
> +    Gated so it only pulls when you're on Darwin.
> +    Make sure the hash matches the one in CMakeLists!
> +  */
> +  sparkle = lib.mkIf (stdenv.hostPlatform.isDarwin) (fetchurl {

`mkIf` wraps a [module system definition](https://nixos.org/manual/nixos/unstable/#sec-option-definitions). It isn't understood by packages or derivation attrs.

Here, you can make the attr optional with:

```suggestion
  ${if stdenv.hostPlatform.isDarwin then "sparkle" else null} = fetchurl {
```

Or you could make the attr nullable with:

```nix
sparkle =
  if stdenv.hostPlatform.isDarwin then
    fetchurl {
      # ...
    }
  else
    null;
```
