From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-repl-kernel: init at unstable-2025-05-05
Date: Tue, 23 Sep 2025 20:54:17 +0000
Message-ID: <444390.rc2373427152@nixpkgs.nixlore.dev>
In-Reply-To: <444390.patch.07bc8504e735@nixpkgs.nixlore.dev>
References: <444390@nixpkgs.nixlore.dev> <444390.patch.07bc8504e735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444390#discussion_r2373427152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang-repl-kernel/default.nix b/pkgs/development/python-modules/clang-repl-kernel/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  postInstall = ''
> +      # Nix-wrap will add PATH/PYTHONPATH automatically to Python scripts in $out/bin.
> +
> +      mkdir -p "$out/bin"
> +
> +      cat > "$out/bin/clang-repl-kernel-start" <<'SH'
> +    #!/usr/bin/env python3

I think it would be easier to write that into its own file and reference it via nix syntax.
