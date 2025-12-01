From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Mon, 01 Dec 2025 16:38:25 +0000
Message-ID: <465444.rc2577822770@nixpkgs.nixlore.dev>
In-Reply-To: <465444.rc2573099572@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.rc2573099572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2577822770
X-GitHub-Login: christoph-heiss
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

Patching in git sources here is actually preferable and cleaner IMO.
Please note that the canonical upstream URL is `https://git.proxmox.com/git/proxmox.git` (which also works better than GitHub).

Another way would be to also checkout the repository as FOD: https://github.com/NixOS/nixpkgs/blob/8bb5646e0bed5dbd3ab08c7a7cc15b75ab4e1d0f/pkgs/by-name/pr/proxmox-backup-client/package.nix#L26-L31

and then just patch in
```
[patch.crates.io]
proxmox-io.path = "../proxmox"
```

which would be even better, I think.
