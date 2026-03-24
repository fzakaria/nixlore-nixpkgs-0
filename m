From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Tue, 24 Mar 2026 06:58:23 +0000
Message-ID: <495033.rc2979449841@nixpkgs.nixlore.dev>
In-Reply-To: <495033.rc2973267090@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.rc2973267090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2979449841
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

> 3.16 has a SHA256 in the CompCert file

Indeed, my bad

> since it works for 3.17, I agree we should remove this ad hoc patch.

This should also make it work on Rocq 9.1 since Compcert 3.16 requires Rocq <= 9.0

BTW, we should probably also make the same IGNORE... for compcert itself (not in this PR though)
