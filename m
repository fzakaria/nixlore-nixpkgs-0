From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 17:01:24 +0000
Message-ID: <553326.rc3792287684@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792287684
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
> @@ -0,0 +1,34 @@
> [...]
> +    propagatedBuildInputs = [ patchelf ];
> +    meta = {
> +      description = "Setup hook that rewrites sonames in libraries bundled with JetBrains IDEs";
> +      teams = [ lib.teams.jetbrains ];
> +    };
> +  }
> +  (
> +    builtins.toFile "shared-libs-hook.sh" ''

IIUC, best practice is to try and keep hook sources in dedicated files:
```suggestion
./shared-libs-hook.sh
```
and use [`substitutions`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook) to inject dependencies.

Inline shell code is also acceptable in cases like this where it's short or trivial, but IIUC it's better to use `writeScript` or `writeShellScript` instead of `toFile`.
