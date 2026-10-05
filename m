From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openbao-agent: init
Date: Mon, 05 Oct 2026 10:29:16 +0000
Message-ID: <557353.rc4182999601@nixpkgs.nixlore.dev>
In-Reply-To: <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
References: <557353@nixpkgs.nixlore.dev> <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557353#discussion_r4182999601
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openbao-agent.nix b/nixos/tests/openbao-agent.nix
> @@ -0,0 +1,68 @@
> [...]
> +      };
> +
> +      # skip init/unseal - `services.openbao` lacks dev mode
> +      systemd.services.openbao-dev = {
> +        description = "OpenBao dev server";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        path = [ pkgs.bash ];

is `pkgs.bash` needed
