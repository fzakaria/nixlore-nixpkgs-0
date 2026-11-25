From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 32.2.2 -> 33.0.3, update & fix plugins with OBS 33
Date: Wed, 25 Nov 2026 09:25:08 +0000
Message-ID: <591735.rc4692809572@nixpkgs.nixlore.dev>
In-Reply-To: <591735.patch.db054d9af0c0@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev> <591735.patch.db054d9af0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735#discussion_r4692809572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
> @@ -9,13 +9,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "norihiro";
>      repo = "obs-color-monitor";
>      tag = finalAttrs.version;
> -    hash = "sha256-2TjkPsudGwB2TNdfVnRqMiUQquAnCdBEmG9N9JLfewo=";
> +    hash = "sha256-QXhFYZLo5TFReI6xsOwB0Ty+Jf9KaefWcCnjMiHJyno=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-QXhFYZLo5TFReI6xsOwB0Ty+Jf9KaefWcCnjMiHJyno=";
```
nit, we usually prefer putting `fetchSubmodules` above `hash` as it impacts the hash. So it's more obvious.
