From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 01 Jun 2026 02:01:19 +0000
Message-ID: <458881.rc3331330375@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc3329880517@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc3329880517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3331330375
X-GitHub-Login: RossSmyth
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

No, what is written is the intended solution. 

The check is: 
`if [[ -n "@failOnAuditFail@" ] then`
and `-n` evaluates true then the string is non-empty, and false when empty.
