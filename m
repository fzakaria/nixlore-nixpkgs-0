From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 31 May 2026 07:44:36 +0000
Message-ID: <458881.rc3329880517@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3329880517
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -16,21 +18,49 @@
> [...]
> +    name = "cargo-audit-hook.sh";
>      substitutions = {
> -      inherit (stdenv.targetPlatform.rust) rustcTargetSpec;
> -      inherit (rust.envVars) setEnv;
> -
> +      inherit (stdenv.targetPlatform.rust.platform) arch os;
> +      auditDatabase = rust-advisory-db;
> +      failOnAuditFail = builtins.toString config.failRustAudit;

This fails `sema-primop-removed-prefix`, because `toString` can be used without the `builtins.` prefix.

Do we actually want `toString` though, or do we want `boolToString` instead?

```nix
nix-repl> toString true
"1"

nix-repl> toString false
""

nix-repl> lib.boolToString true
"true"

nix-repl> lib.boolToString false
"false"
```
