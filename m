From: "sorairolake" <sorairolake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.11.8 -> 0.12.1
Date: Fri, 15 Aug 2025 00:06:04 +0000
Message-ID: <433685.rc2277978858@nixpkgs.nixlore.dev>
In-Reply-To: <433685.patch.751f92d3c8fb@nixpkgs.nixlore.dev>
References: <433685@nixpkgs.nixlore.dev> <433685.patch.751f92d3c8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433685#discussion_r2277978858
X-GitHub-Login: sorairolake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -28,21 +28,20 @@ rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      # Built by ./build.rs using `asciidoctor`
>      installManPage ./target/*/release/build/qrtool*/out/*.?

@philiptaron `build.rs` was removed in version 0.12.1 so this no longer works. To generate man pages, run `asciidoctor` directly.

Example:

```sh
# In the project root directory
asciidoctor -b manpage docs/man/man1/*.1.adoc
```

See also: sorairolake/qrtool@4350eb4ff7a3250e1ba8063a81da61dcd0c38074
