From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 08:00:19 +0000
Message-ID: <568938.rc4596811134@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596811134
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/reverse-proxy.nix b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
> @@ -0,0 +1,182 @@
> [...]
> +            }
> +
> +            handle_path /static/* {
> +              root * ${cfg.package}/share/liberaforms/liberaforms/static
> +              file_server
> +            }
> +
> +            handle /favicon.ico {

Maybe introduce `stateDir` attribute in `let` binding to avoid repeating `/var/lib/liberaforms` path everywhere.
