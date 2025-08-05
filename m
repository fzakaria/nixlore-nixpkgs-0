From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 11:24:35 +0000
Message-ID: <430848.rc2254046134@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253918001@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253918001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2254046134
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -19,34 +19,6 @@
>  let
>    pname = "logs";
>    webpage = "https://erratique.ch/software/${pname}";
> -
> -  optional_deps = [

I think this adds a layer of indirection that makes it both harder to read/follow, but also the intermediate structures are creating more work for Nix to process thru & build these structures. It was more of a burden to unravel this in my head than having to mentally read/write `lwtSupport` in two places.
