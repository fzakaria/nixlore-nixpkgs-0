From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Mon, 01 Dec 2025 17:19:34 +0000
Message-ID: <465444.rc2577960470@nixpkgs.nixlore.dev>
In-Reply-To: <465444.rc2573099572@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.rc2573099572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2577960470
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -4,46 +4,50 @@
> [...]
> +    rev = "b666d5e42f81532f4203c7568457d0a6a55dad99";
> +    hash = "sha256-0XmZ7r72AtNDlo+W+cNRaMw0RJzkEw046YAdeIicCiQ=";
>    };
>  
>    postPatch = ''
>      rm -v .cargo/config.toml
>      cp -v ${./Cargo.lock} Cargo.lock
> +    chmod u+w Cargo.lock

The problem with this approach is that every package version bump adds yet another thing to manually bump, in addition to the cargo lock and locales. Is there any reason to not make the cargo lock writable? It is just replacing the URLs at build time as you can see in the diff above. It doesn't change the actual inputs to the build.
