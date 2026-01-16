From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 19:12:35 +0000
Message-ID: <475836.rc2699672793@nixpkgs.nixlore.dev>
In-Reply-To: <475836.r3672310790@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.r3672310790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699672793
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,171 @@ rec {
> [...]
> +                  allowStorePath = false;
> +                }
> +              else
> +                credential;
> +            encrypted = optionalString cred.encrypted "Encrypted";
> +            assertStringPath =
> +              value:
> +              if !cred.allowStorePath && (strings.isStorePath value || builtins.isPath value) then

for the sake of ease of use, what do you think about disabling protection if `encrypted` is set?
