From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Thu, 05 Mar 2026 16:13:47 +0000
Message-ID: <494791.rc2891002664@nixpkgs.nixlore.dev>
In-Reply-To: <494791.rc2884483948@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.rc2884483948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2891002664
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

Hm, even if the task is disabled it cannot be instantiated. I guess you'd need to patch out the [relevant `buildSrc` code](https://github.com/apple/pkl/blob/0.31.0/buildSrc/src/main/kotlin/pklJavaExecutable.gradle.kts) but maybe `-x check` the juice isn't worth the squeeze here. I won't (and probably can't anyways 😅) block this bump for that.
