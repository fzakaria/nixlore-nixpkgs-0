From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] subsai: init at 1.6.2-unstable-2026-04-20
Date: Thu, 12 Nov 2026 05:28:23 +0000
Message-ID: <586862.rc4546678078@nixpkgs.nixlore.dev>
In-Reply-To: <586862.patch.9f5267d73c0f@nixpkgs.nixlore.dev>
References: <586862@nixpkgs.nixlore.dev> <586862.patch.9f5267d73c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862#discussion_r4546678078
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subsai/package.nix b/pkgs/by-name/su/subsai/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  ffmpeg,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "subsai";
> +  version = "1.6.2-unstable-2026-04-20";

Since upstream doesn't tag releases, should we add
```
passthru.updateScript = nix-update-script { extraArgs = [ "-- │ version=branch" ]; };
```
so r-ryantm bot can auto-update it?
