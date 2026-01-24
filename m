From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.1.1 -> 4.2.5
Date: Sat, 24 Jan 2026 21:25:41 +0000
Message-ID: <483293.rc2724623779@nixpkgs.nixlore.dev>
In-Reply-To: <483293.patch.be0bf5252e95@nixpkgs.nixlore.dev>
References: <483293@nixpkgs.nixlore.dev> <483293.patch.be0bf5252e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483293#discussion_r2724623779
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -33,27 +32,26 @@
> [...]
>    calendarSupport ? false,
> +  # gpu-screen-recorder support was moved to an optional plugin in v4.0.0
> +  gpuScreenRecorderSupport ? false,
>  }:
>  let
>    runtimeDeps = [
>      wget
> +    (python3.withPackages (pp: ([ ] ++ lib.optional calendarSupport pp.pygobject3)))

```suggestion
    (python3.withPackages (pp: (lib.optional calendarSupport pp.pygobject3)))
```
