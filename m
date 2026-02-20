From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Fri, 20 Feb 2026 06:34:04 +0000
Message-ID: <489143.rc2831626415@nixpkgs.nixlore.dev>
In-Reply-To: <489143.patch.75742d265e66@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev> <489143.patch.75742d265e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#discussion_r2831626415
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
> @@ -9,6 +9,9 @@ in
>  
>    services.stalwart = {
>      enable = true;
> +
> +    stateVersion = lib.trivial.release; # Only for the test; please don't do in production

I guess we _could_ have three tests for each functionally different state version but currently the changes are pretty trivial.
