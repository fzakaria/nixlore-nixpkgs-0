From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Fri, 26 Sep 2025 16:29:35 +0000
Message-ID: <444470.rc2382891463@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.50399c0115f6@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.50399c0115f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2382891463
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch b/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch
> @@ -0,0 +1,243 @@
> [...]
> +From: David McFarland <corngood@gmail.com>
> +Date: Fri, 4 Sep 2020 10:15:57 -0300
> +Subject: [PATCH] Cygwin: store tls pointer in win32 tls
> +
> +Use WIN32 TLS instead of stack-relative pointers for TLS. This allows windows
> +fibers and boost coroutines to be used without crashing whenever a syscall is
> +made from a fiber.
> +

```suggestion

NOTE: This should be submitted upstream, but there is a blocker first. In the main branch there are conflicts with new ARM64 support. In addition to fixing the conflicts, we should actually test whether ARM64 builds work too, first.
```

I mean something like that (todo word wrapping)
