From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formatron: init at 0.5.0
Date: Mon, 08 Dec 2025 11:32:14 +0000
Message-ID: <468950.rc2598255881@nixpkgs.nixlore.dev>
In-Reply-To: <468950.patch.26ad20af4aa9@nixpkgs.nixlore.dev>
References: <468950@nixpkgs.nixlore.dev> <468950.patch.26ad20af4aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468950#discussion_r2598255881
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kbnf/default.nix b/pkgs/development/python-modules/kbnf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  build-system = [
> +    maturin

`maturin` should not be in `build-system`. When using `maturinBuildHook`, maturin is already provided by the hook itself. Only include `maturin` explicitly if you're not using the hook.
```suggestion

```
