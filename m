From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwq: init at 0.0.11
Date: Sun, 18 Jan 2026 15:25:26 +0000
Message-ID: <481315.rc2702502982@nixpkgs.nixlore.dev>
In-Reply-To: <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev> <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315#discussion_r2702502982
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-c1vq9yETUYfY2BoXSEmRZj/Ceetu0NkIoVCM3wYy5iY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/d-kuro/gwq/cmd.version=${version}"

It displays incorrect version.

```console
> ./result/bin/gwq --version
gwq version dev (commit: none, built: unknown)
```

This change required on my side. (Adding `v` prefix fails in `testVersion` )

```suggestion
    "-X github.com/d-kuro/gwq/internal/cmd.version=${version}"
```

```console
> ./result/bin/gwq --version
gwq version 0.0.11 (commit: none, built: unknown)
```
