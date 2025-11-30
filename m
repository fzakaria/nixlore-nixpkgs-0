From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Sun, 30 Nov 2025 18:39:35 +0000
Message-ID: <465444.rc2574496489@nixpkgs.nixlore.dev>
In-Reply-To: <465444.rc2573099572@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.rc2573099572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2574496489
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

With a bit of jank, it is possible to avoid the chmod, but I don't think it's worth it
```
  postPatch =
    let
      proxmoxRsRev = "b4aade2a20e12326d2a239279cbc12d12cc50a43";
    in
    ''
      rm -v .cargo/config.toml
      cp -v ${./Cargo.lock} Cargo.lock
      # proxmox-* crates are not on crates.io, so we patch them to git sources
      # The Cargo.lock was generated with this same patch, so sources match
      cat >> Cargo.toml << EOF

[patch.crates-io]
proxmox-io = { git = "https://github.com/proxmox/proxmox-rs", rev = "${proxmoxRsRev}" }
proxmox-lang = { git = "https://github.com/proxmox/proxmox-rs", rev = "${proxmoxRsRev}" }
proxmox-sys = { git = "https://github.com/proxmox/proxmox-rs", rev = "${proxmoxRsRev}" }
EOF
      # pre-generated using `make locale-info.json`
      # depends on non-packaged perl modules and debian-specific files
      cp -v ${./locale-info.json} locale-info.json
    '';
```
but I think this is much worse than
```
  postPatch = ''
    rm -v .cargo/config.toml
    cp -v ${./Cargo.lock} Cargo.lock
    chmod u+w Cargo.lock
    # pre-generated using `make locale-info.json`
    # depends on non-packaged perl modules and debian-specific files
    cp -v ${./locale-info.json} locale-info.json
  '';
```
