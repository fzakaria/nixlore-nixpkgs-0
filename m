From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 15 Mar 2026 16:41:03 +0000
Message-ID: <458881.rc2936990983@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2936990983
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -39,9 +39,16 @@ lib.fix (self: {
> [...]
> +    # Modify bootstrap config if any are added here
>      propagatedBuildInputs = [
>        self.cargoAuditHook
>      ];
> +
> +    passthru.bootstrap = self.cargoBuildHook.overrideAttrs {
> +      propagatedBuildInputs = [ ];
> +    };

Why not makeOverrideable and a `withCargoAuditHook` parameter?  This is an improvement because it's now internal, but it's still unstructured.
