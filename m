From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 01 Jun 2026 01:57:34 +0000
Message-ID: <458881.rc3331320001@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc3329872831@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc3329872831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3331320001
X-GitHub-Login: RossSmyth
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

Yeah, it does run but it won't block anything. I do not think having yet another option for people to remember to enable manually is a good idea, and I've done a decent amount of testing and it doesn't seem to change anything beyond log output. 

So the current idea is:

1. Merge
2. When people update their packages, they should see the log output and see that it is good/bad
3. Maybe later enable `failonAuditFail` sometime in the future
