From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacon-ls: init at 0.23.0
Date: Tue, 28 Oct 2025 22:09:33 +0000
Message-ID: <456597.rc2471194397@nixpkgs.nixlore.dev>
In-Reply-To: <456597.patch.798eabea8097@nixpkgs.nixlore.dev>
References: <456597@nixpkgs.nixlore.dev> <456597.patch.798eabea8097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456597#discussion_r2471194397
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacon-ls/package.nix b/pkgs/by-name/ba/bacon-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "A Language Server for Rust using Bacon diagnostics";
> +    homepage = "https://github.com/crisidev/bacon-ls";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.giggio ];
> +    mainProgram = "bacon-ls";
> +    platforms = lib.platforms.linux;

The package restricts platforms to Linux only, but bacon-ls is a Rust-based tool that should work on other platforms. Unless there's a specific technical limitation (e.g., Linux-only system dependencies), consider using `lib.platforms.unix` or `lib.platforms.all` to support macOS and other Unix-like systems where Rust tooling typically works.
```suggestion
    platforms = lib.platforms.unix;
```
