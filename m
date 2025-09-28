From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-arch-lint: init at 1.13.0
Date: Sun, 28 Sep 2025 20:45:42 +0000
Message-ID: <445236.rc2386329531@nixpkgs.nixlore.dev>
In-Reply-To: <445236.patch.37676209d136@nixpkgs.nixlore.dev>
References: <445236@nixpkgs.nixlore.dev> <445236.patch.37676209d136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445236#discussion_r2386329531
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/fe3dback/${finalAttrs.pname}/internal/app.Version=${finalAttrs.version}"
> +    "-X github.com/fe3dback/${finalAttrs.pname}/internal/app.CommitHash=v${finalAttrs.version}"
> +    "-X github.com/fe3dback/${finalAttrs.pname}/internal/app.BuildTime=19700101-00:00:00"

```suggestion
    "-X github.com/fe3dback/go-arch-lint/internal/app.Version=${finalAttrs.version}"
    "-X github.com/fe3dback/go-arch-lint/internal/app.CommitHash=v${finalAttrs.version}"
    "-X github.com/fe3dback/go-arch-lint/internal/app.BuildTime=19700101-00:00:00"
```
