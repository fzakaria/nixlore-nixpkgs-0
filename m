From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.23.3 -> 0.25.4
Date: Mon, 13 Apr 2026 06:32:58 +0000
Message-ID: <508341.rc3071222078@nixpkgs.nixlore.dev>
In-Reply-To: <508341.rc3066183604@nixpkgs.nixlore.dev>
References: <508341@nixpkgs.nixlore.dev> <508341.rc3066183604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508341#discussion_r3071222078
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -1,25 +1,92 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      nodejs
> +      pnpm
> +      pnpmConfigHook
> +    ];
> +
> +    __darwinAllowLocalNetworking = true;

This is intentional. Turbopack (used by Next.js 16 for production builds) processes CSS through PostCSS by delegating to a Node.js worker process. The IPC between the Rust build and the Node.js worker uses a TCP socket on localhost, which requires `bind()` — blocked by the macOS Nix sandbox without `__darwinAllowLocalNetworking`.
