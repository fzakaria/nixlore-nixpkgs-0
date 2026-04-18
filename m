From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Sat, 18 Apr 2026 20:47:40 +0000
Message-ID: <510288.rc3105812829@nixpkgs.nixlore.dev>
In-Reply-To: <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev> <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288#discussion_r3105812829
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  cmakeFlags = oa.cmakeFlags ++ [
> +    # Disables automatic use of ccache or sccache — compiler caching tools that speed up rebuilds by caching compilation results
> +    (lib.cmakeBool "GGML_CCACHE" false)
> +
> +    # Disables Microsoft's DirectML backend for GGML — a hardware-accelerated compute API on Windows

Sounds like a bug in upstream: they shouldn't attempt to build a win32-only backend on non-win32 platform. Is it reported to upstream?
