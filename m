From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 14:56:25 +0000
Message-ID: <456702.rc2478440119@nixpkgs.nixlore.dev>
In-Reply-To: <456702.patch.83008f09d9b8@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.patch.83008f09d9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2478440119
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    owner = "Stormix";
> +    repo = "deadlock-modmanager";
> +    tag = "v${version}";
> +    hash = "sha256-meCwpdnRYwNiOB8QzdhDC24CtRiMClimCDlv0EvHHgI=";
> +  };
> +
> +  cargoRoot = "apps/desktop";
> +

```suggestion
  cargoRoot = "apps/desktop";
  buildAndTestSubdir = finalAttrs.cargoRoot;
```

This replaces your `buildPhase`/`installPhase`.
https://nixos.org/manual/nixpkgs/unstable/#tauri-hook-example-code-snippet
