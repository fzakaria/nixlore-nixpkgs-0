From: "glop102" <glop102@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Tue, 24 Nov 2026 15:27:26 +0000
Message-ID: <592304.rc4682324065@nixpkgs.nixlore.dev>
In-Reply-To: <592304.rc4673637200@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev> <592304.rc4673637200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#discussion_r4682324065
X-GitHub-Login: glop102
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -302,6 +302,26 @@ where they are known to differ. But there are ways to customize the argument:
> [...]
> +
> +```nix
> +rustPlatform.buildRustPackage {
> +  # ...
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    buildPackages.sqlite

No, and also it was a runCommand instead of a mkDerivation. Bit of a quibble for which is better but using mkDerivation feels like it is testing a bit closer to the example in the doc.
