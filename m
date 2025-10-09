From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Thu, 09 Oct 2025 05:39:43 +0000
Message-ID: <447643.rc2415622391@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2412723369@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2412723369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2415622391
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  '';
> +
> +  # If included, jemalloc needs to be vendored, as they don't support using a pre-built version
> +  # and they compile with specific flags that the nixpkgs version doesn't (and shouldn't) set.
> +  # autoconf wants to write files, so we copy the source to the build directory
> +  # where we can make it writable
> +  preConfigure = lib.optionalString useJemalloc ''
> +    cp -r ${jemalloc.src} /build/jemalloc

Relative paths should work, though this feels kinda messy/brittle:
```
(lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JEMALLOC_TARG" "../../jemalloc")
```
What do you think?

`NIX_BUILD_TOP` is discouraged nowadays afaict (#189691)
