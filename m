From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 20:09:41 +0000
Message-ID: <540530.rc3668839275@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3668403135@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3668403135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668839275
X-GitHub-Login: dtomvan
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

How about putting C+ right now, and documenting that state might get clobbered? AFAICT it's only which session has been used last, and that was also an issue with plasma-login-manager when it got merged, so I don't know
