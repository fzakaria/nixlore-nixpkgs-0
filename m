From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Wed, 04 Mar 2026 17:10:17 +0000
Message-ID: <494791.rc2885018645@nixpkgs.nixlore.dev>
In-Reply-To: <494791.rc2884483948@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.rc2884483948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2885018645
X-GitHub-Login: matdibu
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

I tried to make this more targeted, but this is the only way I got it to work
skill issue on my end, I don't know java/kotlin/gradle
I'll try your suggestion
