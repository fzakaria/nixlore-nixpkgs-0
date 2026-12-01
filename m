From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pelican-wings: 1.0.0-rc.3 -> 1.0.0-rc.4 & pelican-panel: add option to enable plugins
Date: Tue, 01 Dec 2026 13:14:54 +0000
Message-ID: <596019.rc4754634328@nixpkgs.nixlore.dev>
In-Reply-To: <596019.patch.3d979a56d567@nixpkgs.nixlore.dev>
References: <596019@nixpkgs.nixlore.dev> <596019.patch.3d979a56d567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596019#discussion_r4754634328
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
> @@ -39,8 +39,8 @@ The `secretConfigurationFile` option has to be set to the absolute path of a fil
>  To use Podman instead of Docker as container backend you can simply change [](#opt-services.pelican-wings.containerBackend) to `"podman"`.
>  
>  :::note
> -If you do so, keep the OOM killer enabled on every server.
> -Podman uses cgroup v2, which can't disable it, so a server with the OOM killer disabled fails to install or start with cannot disable OOM killer with cgroupv2.
> +If you do so, keep the OOM killer enabled on every server. Podman uses cgroup v2, which can't disable it.
> +From pelican-wings version 1.0.0-rc.4 the OOM killer is internally automatically set to true if Podman is used as container backend.

```suggestion
From pelican-wings version 1.0.0-rc.4 onward the OOM killer is automatically enabled internally if Podman is used as the container backend.
```
nit/typo:
