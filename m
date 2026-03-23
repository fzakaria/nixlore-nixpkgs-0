From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 14:52:22 +0000
Message-ID: <495033.rc2975570063@nixpkgs.nixlore.dev>
In-Reply-To: <495033.rc2973267090@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.rc2973267090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2975570063
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -247,6 +247,10 @@ let
>              version =
>                with lib.versions;
>                lib.switch self.coq.version [
> +                {
> +                  case = range "9.0" "9.1";
> +                  out = "3.16";
> +                }

(You mean that 3.16 is not picked up by default, right?)

Indeed, VST 2.16 was not originally marked as compatible with CompCert 3.17, but Andrew Appel just updated the OPAM file to allow this version (https://github.com/rocq-prover/opam/pull/3650).

We should improve the way we handle the dependency on Rocq and CompCert. Patching the Makefile is confusing and hard to maintain. What about always setting the flags `IGNORECOQVERSION` and `IGNORECOMPCERTVERSION`? If there is a specific conflict we would like to prevent, maybe we could add version checks to this file. We could use the OPAM archive as a reference.
