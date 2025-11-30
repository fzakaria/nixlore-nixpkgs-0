From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Sun, 30 Nov 2025 15:42:57 +0000
Message-ID: <465444.rc2573976937@nixpkgs.nixlore.dev>
In-Reply-To: <465444.rc2573099572@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.rc2573099572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2573976937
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

Even if the hashes are correct, at build time cargo tries to change the source URL in the lock for the deps not pulled from crates.io:

```
proxmox-auto-install-assistant> diff --git a/Cargo.lock.bak b/Cargo.lock
proxmox-auto-install-assistant> index 377a9f9..89a2696 100644
proxmox-auto-install-assistant> --- a/Cargo.lock.bak
proxmox-auto-install-assistant> +++ b/Cargo.lock
proxmox-auto-install-assistant> @@ -1005,7 +1005,7 @@ dependencies = [
proxmox-auto-install-assistant>  [[package]]
proxmox-auto-install-assistant>  name = "proxmox-io"
proxmox-auto-install-assistant>  version = "1.2.1"
proxmox-auto-install-assistant> -source = "git+https://github.com/proxmox/proxmox-rs#b4aade2a20e12326d2a239279cbc12d12cc50a43"
proxmox-auto-install-assistant> +source = "registry+https://github.com/rust-lang/crates.io-index"
proxmox-auto-install-assistant>  dependencies = [
proxmox-auto-install-assistant>   "endian_trait",
proxmox-auto-install-assistant>  ]
proxmox-auto-install-assistant> @@ -1013,7 +1013,7 @@ dependencies = [
proxmox-auto-install-assistant>  [[package]]
proxmox-auto-install-assistant>  name = "proxmox-lang"
proxmox-auto-install-assistant>  version = "1.5.0"
proxmox-auto-install-assistant> -source = "git+https://github.com/proxmox/proxmox-rs#b4aade2a20e12326d2a239279cbc12d12cc50a43"
proxmox-auto-install-assistant> +source = "registry+https://github.com/rust-lang/crates.io-index"
proxmox-auto-install-assistant>
proxmox-auto-install-assistant>  [[package]]
proxmox-auto-install-assistant>  name = "proxmox-post-hook"
proxmox-auto-install-assistant> @@ -1029,7 +1029,7 @@ dependencies = [
proxmox-auto-install-assistant>  [[package]]
proxmox-auto-install-assistant>  name = "proxmox-sys"
proxmox-auto-install-assistant>  version = "1.0.0"
proxmox-auto-install-assistant> -source = "git+https://github.com/proxmox/proxmox-rs#b4aade2a20e12326d2a239279cbc12d12cc50a43"
proxmox-auto-install-assistant> +source = "registry+https://github.com/rust-lang/crates.io-index"
proxmox-auto-install-assistant>  dependencies = [
proxmox-auto-install-assistant>   "anyhow",
proxmox-auto-install-assistant>   "libc",
```
