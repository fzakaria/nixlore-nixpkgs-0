From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:49:41 +0000
Message-ID: <565611.rc4253020869@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253020869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  };
> +
> +  # UVtools.Core reaches OpenCV through Emgu.CV, whose native half upstream
> +  # vendors in build/platforms and also pulls in as Emgu.CV.runtime.mini.*
> +  # NuGet packages. Drop both and use the libcvextern.so built from source,
> +  # which is the counterpart of the managed Emgu.CV 4.13.0.5924 assembly: the
> +  # vendored copy predates it and is missing entry points it declares, such as
> +  # cveBackgroundSubtractorApply1 and cveEstimateTranslation2D.

```suggestion
  # NuGet packages. Drop both and use the libcvextern.so built from source
```
