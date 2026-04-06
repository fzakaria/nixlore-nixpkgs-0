From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: init at 0.2.73
Date: Mon, 06 Apr 2026 16:41:16 +0000
Message-ID: <504922.rc3040509491@nixpkgs.nixlore.dev>
In-Reply-To: <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
References: <504922@nixpkgs.nixlore.dev> <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504922#discussion_r3040509491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexa/package.nix b/pkgs/by-name/ne/nexa/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +  go_1_25,
> +  stdenv,
> +  vulkan-loader,
> +  zlib,
> +
> +  # Feature flags (all enabled by default, set slim = true to disable all optional deps)
> +  slim ? false,
> +  enableCuda ? !slim && stdenv.hostPlatform.isLinux,

```suggestion
  enableCuda ? !slim && config.cudaSupport,
```
we have a standard flag for that
