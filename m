From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: 0.10.1 -> 0.11.0
Date: Fri, 25 Sep 2026 15:13:50 +0000
Message-ID: <565938.rc4105911220@nixpkgs.nixlore.dev>
In-Reply-To: <565938.patch.d347ac79db8d@nixpkgs.nixlore.dev>
References: <565938@nixpkgs.nixlore.dev> <565938.patch.d347ac79db8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565938#discussion_r4105911220
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
> @@ -1,30 +1,103 @@
> [...]
> +  ldflags = [
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  preBuild = ''
> +    rm -rf webui
> +    cp -r ${finalAttrs.webui} webui
> +    go generate

```suggestion
    CC="$CC_FOR_BUILD" LD="$CC_FOR_BUILD" GOOS= GOARCH= go generate
```

```
$ nix build -L .#pkgsCross.aarch64-multiplatform.git-bug
...
error: Cannot build '/nix/store/g4rv8b1v2bpdj1nssd9xir58jw8ad6hs-git-bug-aarch64-unknown-linux-gnu-0.11.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xkgs7p7n3d44jh8wklrn5lbdp3fp804d-git-bug-aarch64-unknown-linux-gnu-0.11.0
       Last 11 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rwxb2rx593aknv5zgcg34piv65yykqxg-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > exit status 255
       > main.go:1: running "go": exit status 1
```
