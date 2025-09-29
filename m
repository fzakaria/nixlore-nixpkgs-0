From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core_9_0: 9.0.0 -> 9.0.1
Date: Mon, 29 Sep 2025 12:29:17 +0000
Message-ID: <447090.rc2387765725@nixpkgs.nixlore.dev>
In-Reply-To: <447090@nixpkgs.nixlore.dev>
References: <447090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447090#discussion_r2387765725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
> @@ -309,7 +309,9 @@ let
>  in
>  patched_compcert.overrideAttrs (
>    o:
> -  lib.optionalAttrs (coq.version != null && coq.version == "dev") {
> -    configurePhase = "${o.configurePhase} -ignore-ocaml-version -ignore-coq-version";
> -  }
> +  lib.optionalAttrs
> +    (coq.version != null && (coq.version == "dev" || lib.versions.isGe "9.0" coq.coq-version))

This looks wrong.

Here is an other fix: https://github.com/NixOS/nixpkgs/pull/447163
