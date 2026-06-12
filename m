From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 07:02:19 +0000
Message-ID: <530947.rc3401348758@nixpkgs.nixlore.dev>
In-Reply-To: <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3401348758
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -26,21 +26,17 @@ let
> [...]
>        fs = pkgs.lib.fileset;
>        nixFilesSrc = fs.toSource {
>          root = ../.;
>          fileset = fs.difference ../. (fs.maybeMissing ../.git);
>        };
>      in
>      {
> -      shell = treefmtEval.config.build.devShell;

was `fmt.shell` defined there only for the sake of using its inputs in `shell.nix`?
