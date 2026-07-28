From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 18:59:09 +0000
Message-ID: <540530.rc3668403135@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668403135
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +      systemd.tmpfiles.settings."10-noctalia-greeter" = {
> +        "/var/lib/noctalia-greeter".d = {
> +          inherit user group;
> +          mode = "0750";
> +        };
> +
> +        "/var/lib/noctalia-greeter/greeter.toml".C = {

with using `C` here means the file is only copied if it doesn't exist, meaning settings changes in the module wont apply after the first activation. upstream do this because the greeter writes some state to the file, but its not ideal. using `C+` would write the file every time but it might clobber some state. upstream plan is to move state out of `greeter.toml` so when they implement that we can change this to `C+` but for now i think the behavior would be unexpected so it would be worth documenting in the option description
