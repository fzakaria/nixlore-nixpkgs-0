From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/onlyoffice: add simple test
Date: Sun, 16 Nov 2025 14:08:37 +0000
Message-ID: <462114.rc2531980362@nixpkgs.nixlore.dev>
In-Reply-To: <462114.patch.f08e8b3ee980@nixpkgs.nixlore.dev>
References: <462114@nixpkgs.nixlore.dev> <462114.patch.f08e8b3ee980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462114#discussion_r2531980362
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/onlyoffice.nix b/nixos/tests/onlyoffice.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +      networking.hosts = {
> +        "::1" = [ "office.example.com" ];
> +      };
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("onlyoffice-docservice.service")

maybe also check that `onlyoffice-converter.service` successfully started?
