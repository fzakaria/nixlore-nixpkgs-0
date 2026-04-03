From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 11:17:56 +0000
Message-ID: <506150.rc3032486408@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032486408
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +      makeWrapper
> +      patchelf
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      install -D "$src" "$out/bin/mpm"

`install -D "$src" "$out/bin/mpm"` doesn’t explicitly set the executable bit. Since `fetchurl` outputs are often non-executable, please set a mode (e.g. install with `-m 755`) to ensure `$out/bin/mpm` is runnable on all platforms.
```suggestion
      install -Dm755 "$src" "$out/bin/mpm"
```
