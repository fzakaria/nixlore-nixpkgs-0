From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 18:39:34 +0000
Message-ID: <536604.rc3501073810@nixpkgs.nixlore.dev>
In-Reply-To: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3501073810
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
> [...]
> -  drvAttrs
> -  // {
> -    inherit name;
> -    inherit unpackPhase configurePhase buildPhase;
> +      ...
> +    }:
> +    {
> +      inherit name;

issue (blocking): pass phase defaults through

These need to reach `mkDerivation`; otherwise stdenv falls back to its default configure/build behavior.

```suggestion
      inherit name;
      inherit unpackPhase configurePhase buildPhase;
```
