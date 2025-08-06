From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Wed, 06 Aug 2025 21:00:40 +0000
Message-ID: <430726.rc2258289588@nixpkgs.nixlore.dev>
In-Reply-To: <430726.rc2258131789@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.rc2258131789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2258289588
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeWrapper,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "jol-cli";
> +  version = "0.17";
> +
> +  src = fetchurl {

I thought about it, tried searching on the nixpkgs manual for any recommendation of what should be done in the case that a package has both open-source code and platform-independent binaries pre-built, but did not find anything about it.

There are pros like the build is fast and uses fewer CI resources. There are cons, like being less "hackable", you can't just override the src attribute to your fork of the code.

I ended up getting from Maven to follow other similar packages on nixpkgs like:
- [spring-boot-cli](https://github.com/NixOS/nixpkgs/blob/7c211acb7dc973b26e280259c886f04a59690480/pkgs/by-name/sp/spring-boot-cli/package.nix#L14)
- [jetty](https://github.com/NixOS/nixpkgs/blob/6ed440b796a4bff339c2219d998a698bf73189f1/pkgs/servers/http/jetty/default.nix#L17)
- [BFG repo cleaner](https://github.com/NixOS/nixpkgs/blob/6ed440b796a4bff339c2219d998a698bf73189f1/pkgs/by-name/bf/bfg-repo-cleaner/package.nix#L17)
- [asciidoctorj](https://github.com/NixOS/nixpkgs/blob/6ed440b796a4bff339c2219d998a698bf73189f1/pkgs/by-name/as/asciidoctorj/package.nix#L14)
- [swagger-codegen](https://github.com/NixOS/nixpkgs/blob/6ed440b796a4bff339c2219d998a698bf73189f1/pkgs/by-name/sw/swagger-codegen3/package.nix#L22)
- [closure compiler](https://github.com/NixOS/nixpkgs/blob/6ed440b796a4bff339c2219d998a698bf73189f1/pkgs/by-name/cl/closurecompiler/package.nix#L14)

All those have source available, but the nix package fetches the pre-built jar from maven.
