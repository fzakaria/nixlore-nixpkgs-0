From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Thu, 09 Oct 2025 19:16:01 +0000
Message-ID: <447643.rc2417737157@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2412723369@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2412723369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2417737157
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

Oh it is? I didn't know, thanks for pointing that out!

I've updated it to use relative paths
