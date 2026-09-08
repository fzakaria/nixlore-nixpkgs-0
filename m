From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Tue, 08 Sep 2026 15:46:04 +0000
Message-ID: <559923.rc3959711450@nixpkgs.nixlore.dev>
In-Reply-To: <559923.rc3958765887@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.rc3958765887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r3959711450
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/charrua/server.nix b/pkgs/development/ocaml-modules/charrua/server.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [
> +    alcotest
> +    cstruct-unix
> +  ];
> +
> +  meta = charrua.meta // {
> +    description = "DHCP server library";
> +  };

> You should inherit meta attributes, else the file position would be wrong.

In general, I agree.

But in this specific case, `meta.position` is correct due to how it is implemented:

https://github.com/NixOS/nixpkgs/blob/d6524aaca2ff07876657ae2b323f24be4874944b/pkgs/stdenv/generic/make-derivation.nix#L933-L941
