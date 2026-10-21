From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Wed, 21 Oct 2026 04:20:30 +0000
Message-ID: <431137.rc4332999300@nixpkgs.nixlore.dev>
In-Reply-To: <431137.rc4330439462@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev> <431137.rc4330439462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#discussion_r4332999300
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/core/package.nix b/pkgs/by-name/co/core/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    changelog = "https://core-lang.dev/changes.html";
> +    license = with lib.licenses; [
> +      eupl12
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "core";
> +    # The arm64 backend and the macOS support do not compile

Yes.  On aarch64-linux, `core/src/cpu/arm64.rs` still uses `lazy_static`, which is no longer a dependency.  On macOS, the build also fails on Linux-only rustix and `madvise` APIs, on `libc` being used without being a dependency, and on `extern` blocks that Rust 2024 requires to be `unsafe`.  These need fixing upstream, so I'd keep it to x86_64-linux for now.
