From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 13:07:04 +0000
Message-ID: <430848.rc2254291365@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253912187@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253912187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2254291365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -57,9 +57,9 @@ else
>      name = "ocaml${ocaml.version}-${pname}-${version}";
>      version = "0.8.0";
>  
> -    src = fetchurl {
> +    src = fetchzip {

We are not doing that in Nixpkgs, but if we use fetchurl, it is possible to do that manually (e.g. for a reviewer of the change or an interested user) or even automatically (e.g. it wouldn't be hard to write a tool for `ocamlPackages` that does that). However, if we use output hashes this is impossible or at least requires extra network and computing resources unnecessarily.
