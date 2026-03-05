From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 18:36:22 +0000
Message-ID: <496253.rc2891568745@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2891568745
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,86 @@
> [...]
> -
> -    nativeInstallCheckInputs = [
> -      versionCheckHook
> -    ];
> -    versionCheckProgram = "${placeholder "out"}/bin/hx";
> -    doInstallCheck = true;
> +    inherit (helix-unwrapped) version meta;
> +    nativeBuildInputs = [ makeWrapper ];

Better supported on all platforms.
```suggestion
    nativeBuildInputs = [ makeBinaryWrapper ];
```
