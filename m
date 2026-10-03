From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libddwaf: init at 2.0.1
Date: Sat, 03 Oct 2026 17:58:19 +0000
Message-ID: <566330.rc4174221257@nixpkgs.nixlore.dev>
In-Reply-To: <566330.patch.aa45c50b3202@nixpkgs.nixlore.dev>
References: <566330@nixpkgs.nixlore.dev> <566330.patch.aa45c50b3202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566330#discussion_r4174221257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libddwaf/package.nix b/pkgs/by-name/li/libddwaf/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    EOF
> +    substituteInPlace cmake/shared.cmake --replace-fail '-static-libstdc++' '-lstdc++'
> +  '';
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "LIBDDWAF_TESTING" false)
> +    (lib.cmakeBool "LIBDDWAF_BUILD_STATIC" false)
> +    (lib.cmakeFeature "GIT_COMMIT" "affa1897d1613e36258ce0e68d7eb0fbd5ffa4bf")

```suggestion
    (lib.cmakeFeature "GIT_COMMIT" finalAttrs.src.rev)
```

no one is going to update that with the next version
