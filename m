From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Tue, 31 Mar 2026 15:28:42 +0000
Message-ID: <502029.rc3016669901@nixpkgs.nixlore.dev>
In-Reply-To: <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev> <502029.patch.4e1d75500f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#discussion_r3016669901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -33,6 +33,22 @@ buildGoModule (finalAttrs: {
> [...]
> +    export version='v${finalAttrs.version}'
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    # full test suite expects pristine/fresh database(s), thus opting to use `-short` flag to skip those integration tests
> +    # https://github.com/ory/hydra/blob/83559dffbb7b1bdd3a05dd6210654c3f5a876771/Makefile#L71
> +    go test -failfast -short -tags sqlite,sqlite_omit_load_extension ./...

```suggestion
    go test -short -tags sqlite,sqlite_omit_load_extension ./...
```
we want to know all failed tests in hydra/CI

Does our default checkPhase in go not allow to set tags?
