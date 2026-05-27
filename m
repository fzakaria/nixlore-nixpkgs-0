From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Wed, 27 May 2026 13:52:41 +0000
Message-ID: <517382.rc3311230344@nixpkgs.nixlore.dev>
In-Reply-To: <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3311230344
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -131,6 +135,25 @@ sub runConfig {
>  runConfig;
>  runConfig;
>  
> +# Strip the sentinel from the generated files. Anywhere we answered with
> +# it, `make config` wrote it into .config (and from there into auto.conf),
> +# and removing every occurrence leaves CONFIG_FOO="".
> +{
> +    local @ARGV = ("$buildRoot/.config", "$buildRoot/include/config/auto.conf");

Why do we replace in auto.conf as well rather than letting Make take care of it?
