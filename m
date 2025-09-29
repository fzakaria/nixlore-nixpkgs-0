From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core_9_0: 9.0.0 -> 9.0.1
Date: Mon, 29 Sep 2025 14:49:28 +0000
Message-ID: <447090.rc2388271904@nixpkgs.nixlore.dev>
In-Reply-To: <447090.rc2387765725@nixpkgs.nixlore.dev>
References: <447090@nixpkgs.nixlore.dev> <447090.rc2387765725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447090#discussion_r2388271904
X-GitHub-Login: proux01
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

Well, I got tired of all those patches but if you have the patience for them, thanks for doing it.
