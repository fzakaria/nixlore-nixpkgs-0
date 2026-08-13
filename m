From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Thu, 13 Aug 2026 07:17:20 +0000
Message-ID: <512162.rc3773226023@nixpkgs.nixlore.dev>
In-Reply-To: <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3773226023
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hister.nix b/nixos/tests/hister.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    services.hister = {
> +      enable = true;
> +      port = 4435;
> +      dataDir = "/srv/hister-data";
> +      settings.app.title = "NixOS Hister Custom Data";
> +    };
> +  };

Instead of spinning up 3 VMs in parallel for the different variants, it would probably be more efficient to make use of `specialisations`. See for example https://github.com/NixOS/nixpkgs/blob/da997b4d6ae85df4b073600604a182d1aae43060/nixos/tests/kvrocks.nix
