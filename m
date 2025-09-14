From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc-wrapper,bintools-wrapper}: drop pie hardening flag
Date: Sun, 14 Sep 2025 14:03:33 +0000
Message-ID: <442510.rc2347347733@nixpkgs.nixlore.dev>
In-Reply-To: <442510@nixpkgs.nixlore.dev>
References: <442510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442510#discussion_r2347347733
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/go-default-pie.patch b/pkgs/development/compilers/go/go-default-pie.patch
> @@ -0,0 +1,47 @@
> [...]
> + 		if goarch != "arm64" {
> + 			return true
> +@@ -225,7 +229,6 @@ func InternalLinkPIESupported(goos, goarch string) bool {
> + 	switch goos + "/" + goarch {
> + 	case "android/arm64",
> + 		"darwin/amd64", "darwin/arm64",
> +-		"linux/amd64", "linux/arm64", "linux/loong64", "linux/ppc64le",
> + 		"windows/386", "windows/amd64", "windows/arm", "windows/arm64":

We could alternatively try to teach go to use the right elf interpreter path when the internal linker is used.

`GO_LDSO` can be set at build time, or we could teach this part of elf.go to look it up at runtime if setting at build time is inadequate.

src/cmd/link/internal/ld/elf.go:
```go
		if interpreter == "" && buildcfg.GOOS == runtime.GOOS && buildcfg.GOARCH == runtime.GOARCH && buildcfg.GO_LDSO != "" {
			interpreter = buildcfg.GO_LDSO
		}
```
