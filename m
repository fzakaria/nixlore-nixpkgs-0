From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Wed, 04 Mar 2026 15:35:09 +0000
Message-ID: <494791.rc2884483948@nixpkgs.nixlore.dev>
In-Reply-To: <494791.patch.c1eb08d0eb17@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.patch.c1eb08d0eb17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2884483948
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -52,11 +54,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-x"
>      "spotlessCheck"
> +    # disable the checks to work around this issue:
> +    # Could not determine the dependencies of task ':pkl-cli:check'.
> +    # > Could not create task ':pkl-cli:testStartJavaExecutableJdk17'.
> +    #    > Cannot find a Java installation on your machine (Linux 6.18.13 amd64) matching: {languageVersion=17, vendor=any vendor, implementation=vendor-specific, nativeImageCapable=false}. Toolchain auto-provisioning is not enabled.
> +    "-x"
> +    "check"

I think `-x :pkl-cli:testStartJavaExecutableJdkN` (repeat for each N in 8,11,17,21) also works since we should probably still run the tests that are possible in the build environment. This seems to be some kinda integration test that isn't so important to us since we only target a single JDK version, but other (unit) tests are still relevant.

Alternatively you could also replace [this function](https://github.com/apple/pkl/blob/0.31.0/buildSrc/src/main/kotlin/BuildInfo.kt#L232-L238) to just always return false so that all of these tests get skipped in one fell swoop.
