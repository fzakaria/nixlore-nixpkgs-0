From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 20:25:10 +0000
Message-ID: <524984.rc3313636515@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313636515
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/tab-bar-indexed/default.nix b/pkgs/by-name/ze/zellij/plugins/rust/tab-bar-indexed/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postPatch = ''
> +    # https://github.com/ivoronin/zellij-tab-bar-indexed/pull/5
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  cargoBuildFlags = [ "--bin=${_binary}" ];

```suggestion
  cargoBuildFlags = [ "--bin=tab-bar" ];
```
