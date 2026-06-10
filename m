From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 18:02:19 +0000
Message-ID: <530106.rc3390448759@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.45d40120be49@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.45d40120be49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3390448759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -18,7 +24,11 @@ let
>  in
>  {
>    options.security.run0 = {
> -    wheelNeedsPassword = lib.mkOption {
> +    enable = mkEnableOption "support for run0" // {
> +      default = true;
> +    };

It won't, see here.
