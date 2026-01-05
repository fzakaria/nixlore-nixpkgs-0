From: "zivarah" <zivarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add rust opt-in
Date: Mon, 05 Jan 2026 02:21:47 +0000
Message-ID: <476300.rc2660128266@nixpkgs.nixlore.dev>
In-Reply-To: <476300.patch.0869356f401a@nixpkgs.nixlore.dev>
References: <476300@nixpkgs.nixlore.dev> <476300.patch.0869356f401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476300#discussion_r2660128266
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -186,6 +189,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals withLibsecret [
>      glib
>      libsecret
> +  ]
> +  ++ lib.optionals rustSupport [
> +    cargo
> +    rustc

Hm -- it occurs to me that I (unintentionally) added this to the `buildInputs` rather than `nativeBuildInputs`. Assuming my understanding of the two is correct, I put it in the wrong place since both `cargo` and `rustc` are build-time-only tools rather than anything needed at runtime.

I'll submit a follow-up PR to address this.
