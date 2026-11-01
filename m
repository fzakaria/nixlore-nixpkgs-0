From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jellyfin-mpv-shim: 3.1.0 -> 3.3.0, python3Packages.python-mpv-jsonipc: 1.4.0 -> 1.5.0
Date: Sun, 01 Nov 2026 19:13:51 +0000
Message-ID: <581026.rc4436979748@nixpkgs.nixlore.dev>
In-Reply-To: <581026.patch.e020f3a9b770@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev> <581026.patch.e020f3a9b770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026#discussion_r4436979748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
> @@ -2,32 +2,41 @@
> [...]
> -  # 'mpv-jsonipc' does not have any tests
> -  doCheck = false;
> +  nativeCheckInputs = [ unittestCheckHook ] ++ lib.optional (!stdenvNoCC.hostPlatform.isDarwin) mpv;
> +
> +  unittestFlags = lib.cli.toCommandLineGNU { } {
> +    start-directory = "tests";
> +    verbose = true;
> +  };

```suggestion
  unittestFlags = [
    "--start-directory=tests"
    "--verbose
  ];
```
