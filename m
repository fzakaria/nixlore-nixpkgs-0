From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Wed, 02 Sep 2026 13:38:28 +0000
Message-ID: <464976.rc3914687203@nixpkgs.nixlore.dev>
In-Reply-To: <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r3914687203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ]
> +  ++ lib.optionals headless [ "-DCINDER_HEADLESS=ON" ]
> +  ++ lib.optionals (!enableVideo) [ "-DCINDER_DISABLE_VIDEO=ON" ]
> +  ++ lib.optionals (!enableAudio) [ "-DCINDER_DISABLE_AUDIO=ON" ]
> +  ++ lib.optionals buildTests [ "-DCINDER_BUILD_TESTS=ON" ]

Can we use finalAttrs here?

```suggestion
  ++ lib.optionals finalAttrs.finalPackage.doCheck [ "-DCINDER_BUILD_TESTS=ON" ]
```
