From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:50:07 +0000
Message-ID: <565611.rc4253023180@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253023180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  # which is the counterpart of the managed Emgu.CV 4.13.0.5924 assembly: the
> +  # vendored copy predates it and is missing entry points it declares, such as
> +  # cveBackgroundSubtractorApply1 and cveEstimateTranslation2D.
> +  postPatch = ''
> +    # libcvextern.so and the managed Emgu.CV assembly have to come from the
> +    # same Emgu CV release, or P/Invoke entry points go missing at runtime, on
> +    # whichever code path happens to need them. Fail the build rather than let
> +    # the two pins drift apart on an update.

```suggestion
    # libcvextern.so and the managed Emgu.CV assembly have to come from the
    # same Emgu CV release to be compatible
```
