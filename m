From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud30: 30.0.15 -> 30.0.16
Date: Thu, 25 Sep 2025 20:41:55 +0000
Message-ID: <446065.rc2380281411@nixpkgs.nixlore.dev>
In-Reply-To: <446065.rc2380167503@nixpkgs.nixlore.dev>
References: <446065@nixpkgs.nixlore.dev> <446065.rc2380167503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446065#discussion_r2380281411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -59,9 +59,10 @@ let
> [...]
>  {
>    nextcloud30 = generic {
> -    version = "30.0.15";
> -    hash = "sha256-8zVS0xhel60aX+V6Sf4rVaNh3I5Pkl+xK1kgR9Hw5qU=";
> +    version = "30.0.16";
> +    hash = "sha256-YjbUrna8REq7U0lLN4AxWheqxUrxtC4+/gzGvRnf8zA=";
>      packages = nextcloud30Packages;
> +    eol = true;

> I don't see a benefit in delaying this, as it's literally the same version in the next batch and it will be just as much EOL then as now.

Right now it's the latest patch-level though, so not vulnerable, right?
With that reasoning you could also spare the last release I'd say.

> When done later, this version might already have some unpatched vulnerabilities. So it makes everyone upgrade earlier to a safe or at least upgradable version.

The problem here is that this is an all-or-nothing switch.

This would be yet another case for where the problems/rfc127-infrastructure would be nice. But there's a major difference between "still on a supported patch-level" and "EOL" or even "vulnerable".
