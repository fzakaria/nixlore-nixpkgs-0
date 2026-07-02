From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Thu, 02 Jul 2026 17:07:03 +0000
Message-ID: <536604.rc3514863909@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3501073810@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3501073810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3514863909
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

No, I don't think `preInstall ? ""` / `postInstall ? ""` need to be added back.

Caller-provided hooks still pass through via the original attr set into `mkDerivation`; they only need explicit defaults if the helper itself reads the variables before passing attrs on. I verified this with `fishPlugins.bass`, which still uses `postInstall` and installs `__bass.py` correctly.
