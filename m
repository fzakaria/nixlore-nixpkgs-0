From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Fri, 04 Dec 2026 17:49:55 +0000
Message-ID: <597017.rc4803600106@nixpkgs.nixlore.dev>
In-Reply-To: <597017.rc4803400771@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev> <597017.rc4803400771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#discussion_r4803600106
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/backend.nix b/nixos/modules/system/service/backend.nix
> @@ -0,0 +1,18 @@
> [...]
> +    example = "openrc";
> +    description = ''
> +      Which service manager backend handles NixOS modular services (`system.services`).
> +
> +      - `systemd`: generate systemd units.
> +      - `openrc`: generate OpenRC init scripts.
> +    '';
> +  };

For each service manager one wishes to run, a separate set of files and entries must be created so that the service manager knows how to manage its services. This is standard practice. The backend switch itself merely ensures that the backend can be swapped out. How a service sets up its scripts is governed by the corresponding backend declaration located in `/nixos/system/service/BACKENDNAME/`. Since the corresponding scripts for the assigned services are created only for the selected backend, ultimately only that specific service manager can manage them. It is not possible to manage all services with it. For that to happen, OpenRC, for example, would need to be integrated much more deeply into the NixOS system architecture—and that is something I don’t feel ready to take on just yet.
