From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 32.2.2 -> 33.0.3, update & fix plugins with OBS 33
Date: Wed, 25 Nov 2026 09:26:44 +0000
Message-ID: <591735.rc4692830610@nixpkgs.nixlore.dev>
In-Reply-To: <591735.patch.707c56abde7b@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev> <591735.patch.707c56abde7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735#discussion_r4692830610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -182,6 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "--preset"
>      "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
>      "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"

```suggestion
    (lib.cmakeFeature "OBS_VERSION_OVERRIDE" finalAttrs.version)
```
If you don't mind, also migrate the other flags to `cmakeFeature` and `cmakeBool`.
