From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 31 May 2026 07:36:53 +0000
Message-ID: <458881.rc3329872831@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3329872831
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -16,21 +18,49 @@
> [...]
> +      pkgsHostTarget.cargo-audit
> +      pkgsHostTarget.jq
> +    ];
> +  } ./cargo-audit-hook.sh;
> +
> +  cargoBuildHook = lib.makeOverridable (
> +    {
> +      withCargoAuditHook ? true,

> > FYI I'm still not sure about doing this by default, and will leave that decision to someone else. I'm just reviewing for code quality.
>
> Luckily it is not done by default so there is not much to worry about. It is just possible to do it in the future.

I think I'm missing something, because to me having `withCargoAuditHook` default to true means the _hook_ is used by default. The PR title also says "run by default".

Are you talking about `failOnAuditFail` when you say "it is just possible to do it in the future"?
