From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfait: init at 0.4.9
Date: Sun, 15 Feb 2026 03:19:08 +0000
Message-ID: <490556.rc2808440667@nixpkgs.nixlore.dev>
In-Reply-To: <490556.r3803300767@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev> <490556.r3803300767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556#discussion_r2808440667
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      exit 1
> +    fi
> +
> +    # Install npm dependencies
> +    npm ci
> +
> +    cd src-tauri
> +  '';

`npm ci` will attempt to download dependencies from the network unless the dependency tree is vendored/provided via fixed-output derivations. In Nix sandboxes/CI this typically fails. Use a reproducible Node dependency approach (e.g., `fetchNpmDeps` + `npmConfigHook` / `npmHooks`, or otherwise prefetch and point npm to an offline cache) so the build does not require network access.
