From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:22:51 +0000
Message-ID: <530947.rc3404752403@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401348758@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401348758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404752403
X-GitHub-Login: MattSturgeon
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

The treefmt-nix impl is: https://github.com/numtide/treefmt-nix/blob/790751ff7fd3801feeaf96d7dc416a8d581265ba/module-options.nix#L356-L358
```nix
pkgs.mkShell {
  nativeBuildInputs = [ config.build.wrapper ] ++ (lib.attrValues config.build.programs);
}
```

The `treefmt.withConfig` equivalent would be:
```nix
pkgs.mkShellNoCC {
  packages = [ treefmt ] ++ treefmt.config.runtimeInputs;
}
```

---

> only for the sake of using its inputs in `shell.nix`

Probably, but unverified.
