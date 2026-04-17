From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 149.0-1 -> 149.0.2-2
Date: Fri, 17 Apr 2026 13:17:46 +0000
Message-ID: <508051.rc3100566549@nixpkgs.nixlore.dev>
In-Reply-To: <508051.rc3100349824@nixpkgs.nixlore.dev>
References: <508051@nixpkgs.nixlore.dev> <508051.rc3100349824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508051#discussion_r3100566549
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
> @@ -48,5 +48,5 @@ in
>  }).override
>    {
>      crashreporterSupport = false;
> -    enableOfficialBranding = false;
> +    enableOfficialBranding = true;

Upstream has enabled `MOZILLA_OFFICIAL=1`. Setting `enableOfficialBranding` to true and overriding the default branding with `branding = ...` will make it so it will be set and not override the Librewolf branding with the Firefox one.
https://codeberg.org/librewolf/source/src/commit/060eacbc37b9f98eab30b45d7b86cd5d4399c413/assets/mozconfig.new#L30

I should've probably documented it.
