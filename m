From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 07:13:03 +0000
Message-ID: <495033.rc2973267090@nixpkgs.nixlore.dev>
In-Reply-To: <495033.patch.52f1e7f6ac74@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev> <495033.patch.52f1e7f6ac74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#discussion_r2973267090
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

We don't have 3.16 in nixpkgs: https://github.com/NixOS/nixpkgs/blob/9a50eb242f5449d99c3b44dfb5b0eac6fc38807f/pkgs/development/coq-modules/compcert/default.nix#L51
If VST 2.16 works with Compcert 3.17, it would be better to simply remove these lines.
