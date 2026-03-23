From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 15:15:09 +0000
Message-ID: <495033.rc2975712199@nixpkgs.nixlore.dev>
In-Reply-To: <495033.rc2973267090@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.rc2973267090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2975712199
X-GitHub-Login: proux01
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

> (You mean that 3.16 is not picked up by default, right?)

Not just that, if you look into nixpkgs/pkgs/development/coq-modules/compcert/default.nix you'll see that no version 3.16 is known of nixpkgs. I guess setting `3.16` here only work because there is some git tag `3.16` in the compcert repo but then you probably don't get all the workarounds for compcert's configure script to work from nixpkgs/pkgs/development/coq-modules/compcert/default.nix and things will break. As I said, you'd better not tinker with compcert version here if it isn't absolutely required.
