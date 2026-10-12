From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Mon, 12 Oct 2026 23:39:20 +0000
Message-ID: <571763.rc4253283809@nixpkgs.nixlore.dev>
In-Reply-To: <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4253283809
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -133,3 +133,56 @@ OpenJDK. For instance, to use the GNU Java Compiler:
> [...]
> +The builder installs `${jarName}-${version}.jar` and a `${jarName}.jar` symlink into `$out/share/java/`.
> +
> +### Attribute reference {#sec-java-buildJavaPackage-attributes}
> +
> +`buildJavaPackage` accepts standard `stdenvNoCC.mkDerivation` attributes, plus:
> +
> +* `jdk` (optional, default `buildPackages.jdk`): Compiler package for `nativeBuildInputs`.
> +* `javaRelease` (optional, default `8`): Target Java release version passed to `javac --release`. Set to `null` to omit `--release` and pass custom `-source` and `-target` flags in `javacFlags`.

I have some concern about this defaulting to `--release 8`.

IMO, this should default to `null`, so it builds for the specified `jdk` by default.
`--release 8` will mean that specifying `jdk = openjdk8;` will fail to build, for instance.
Additionally, most Java code nowadays is written for a newer version of Java.

Defaulting to the JDK's version by not providing `--release` (or requiring the user to specify it instead of having a default) feels  like the best way to handle it.
