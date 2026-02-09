From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 05:34:31 +0000
Message-ID: <488581.rc2780696358@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2780696358
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  SYSTEM_ELECTRON_VERSION = electron_38.version;
> +
> +  # Configuration phase
> +  preConfigure = ''
> +    export HOME=$(mktemp -d)
> +    export PNPM_HOME="$HOME/.pnpm"
> +  '';

```suggestion
  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
```

Please use `writableTmpDirAsHomeHook` instead.
