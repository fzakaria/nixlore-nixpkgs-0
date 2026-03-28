From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmux: init at 0.60.0
Date: Sat, 28 Mar 2026 08:49:19 +0000
Message-ID: <493537.rc3004525911@nixpkgs.nixlore.dev>
In-Reply-To: <493537.patch.32340a852240@nixpkgs.nixlore.dev>
References: <493537@nixpkgs.nixlore.dev> <493537.patch.32340a852240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493537#discussion_r3004525911
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/manaflow-ai/cmux/releases/download/v${finalAttrs.version}/cmux-macos.dmg";
> +    hash = "sha256-aIy/4dJSE7kl3VH1OpdtU1fqToac+LeLx/5qZF8CpbY=";
> +  };
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  sourceRoot = ".";

Starting from v0.61.0, the DMG uses APFS (lzfse/lzvn compressed) instead of HFS. `undmg` only supports HFS and will fail with `error: only HFS file systems are supported`.

You'll need to switch to `hdiutil`:

```suggestion
  dontUnpack = true;
```

And update the `installPhase` to mount/unmount the DMG:

```nix
installPhase = ''
  runHook preInstall

  mnt=$(mktemp -d)
  /usr/bin/hdiutil attach $src -nobrowse -readonly -mountpoint $mnt

  mkdir -p $out/Applications
  cp -r $mnt/*.app $out/Applications

  /usr/bin/hdiutil detach $mnt

  runHook postInstall
'';
```
