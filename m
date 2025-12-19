From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Fri, 19 Dec 2025 22:57:23 +0000
Message-ID: <472539.rc2636517174@nixpkgs.nixlore.dev>
In-Reply-To: <472539.patch.b171533ebde4@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev> <472539.patch.b171533ebde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#discussion_r2636517174
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subconverter/package.nix b/pkgs/by-name/su/subconverter/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  # Fix link error by aliasing the unhandled promise API to the legacy symbol.
> +  #   undefined reference to `JS_SetHostUnhandledPromiseRejectionTracker'
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DJS_SetHostUnhandledPromiseRejectionTracker=JS_SetHostPromiseRejectionTracker")
> +  ];
> +
> +  # to fix `realpath` buffer overflow detection crash

Disabling fortify hardening to work around a buffer overflow detection is a security concern. This suggests there may be an underlying buffer overflow issue in the code. Consider investigating the root cause of the realpath buffer overflow and either fixing it upstream or using a safer alternative. If this workaround is necessary, it should be documented with more detail about which specific code path triggers the issue and why it's a false positive.
```suggestion
  # Work around a crash caused by glibc FORTIFY_SOURCE detecting a buffer overflow
  # in an upstream realpath(...) call used during startup to resolve configuration
  # and asset paths. With fortify enabled, the binary aborts early instead of
  # running; disabling fortify here restores upstream behavior at the cost of
  # reduced hardening for this package.
  #
  # Long term, this should be fixed in upstream subconverter (e.g. by using a
  # safer realpath wrapper or avoiding fixed-size buffers). Until then, we keep
  # this localized hardening exception so the package remains usable.
```
