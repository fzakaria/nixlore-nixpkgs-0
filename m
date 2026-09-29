From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 22:40:37 +0000
Message-ID: <557438.rc4139053810@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139053810
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  pnpmConfigHook,
> +  pnpmBuildHook,
> +  typescript,
> +  ffmpeg-headless,
> +  makeWrapper,
> +  gitMinimal,
> +  writableTmpDirAsHomeHook,
> +}:

```suggestion
{
  lib,
  buildGo127Module,
  fetchFromGitHub,
  stdenvNoCC,
  nix-update-script,
  nodejs-slim_24,
  pnpm_11,
  fetchPnpmDeps,
  pnpmConfigHook,
  pnpmBuildHook,
  ffmpeg-headless,
  makeBinaryWrapper,
  versionCheckHook,
}:
```
`fetchpatch`, `typescript`, `gitMinimal`, and `writableTmpDirAsHomeHook` are not needed if you take my suggestions below.

IMO it's better to pin the node major version, and only `nodejs-slim` is needed when using `pnpm`, since you don't need `npm` or `corepack`.

It's also better to use `makeBinaryWrapper` unless there's a good reason not to that I'm not seeing.
