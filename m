From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Fri, 25 Jul 2025 08:12:50 +0000
Message-ID: <427334.rc2230467350@nixpkgs.nixlore.dev>
In-Reply-To: <427334.patch.969cc016b0c0@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev> <427334.patch.969cc016b0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#discussion_r2230467350
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -194,6 +194,12 @@ Specifies the contents of the `go.sum` file and triggers rebuilds when it change
> [...]
>  Defaults to `null`
>  
> +### `buildTestBinaries` {#var-go-buildTestBinaries}
> +
> +This option allows to compile test binaries instead of the usual binaries produced by a package.
> +Go can [compile test into binaries](https://pkg.go.dev/cmd/go#hdr-Test_packages) using the `go test -c` command.
> +These binaries can then be executed at a later point (outside the Nix sandbox) to run the tests.
> +This is mostly useful for downstream consumers to run integration or end-to-end tests that won't work in the Nix sandbox, for example require network access.

```suggestion
This is mostly useful for downstream consumers to run integration or end-to-end tests that won't work in the Nix sandbox, for example because they require network access.
```
