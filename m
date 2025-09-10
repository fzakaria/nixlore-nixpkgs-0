From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Wed, 10 Sep 2025 12:15:42 +0000
Message-ID: <441127.rc2336561330@nixpkgs.nixlore.dev>
In-Reply-To: <441127.rc2329856625@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev> <441127.rc2329856625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#discussion_r2336561330
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conan/lwt.nix b/pkgs/development/ocaml-modules/conan/lwt.nix
> @@ -0,0 +1,30 @@
> [...]
> +  crowbar,
> +  fmt,
> +  rresult,
> +}:
> +
> +buildDunePackage {
> +  pname = "conan-lwt";
> +  inherit (conan) version src meta;

Sorry: I'm not familiar enough to have my own suggestions. And I won't block on it if you don't think it makes sense.

From the outside looking in, I was just confused why three seemingly distinct packages (or variants?) would have identical descriptions.

Is the lwt in the package name [this one](https://github.com/ocsigen/lwt)? Is the `-lwt` package a variant with bindings for that library or with features enabled for that library or using that library as a backend for something?

Again: what does `-unix` imply in the other package name? Is that the only version of the package that should be used on POSIX and UNIX-like systems? Would that one be used on NixOS, or would it be more suitable for non-NixOS systems?

And if there are these variants, when would someone prefer to use the non-variant package; the one without a suffix?

These are the kinda questions that bespoke `description`s or `longDescription`s could clarify.

But again: if you think this is unnecessary I won't block on it; I'm just asking the question.
