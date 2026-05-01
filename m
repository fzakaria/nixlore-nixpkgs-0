From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.{compiler,packages}.microhs: Support cross
Date: Fri, 01 May 2026 13:32:06 +0000
Message-ID: <515258.rc3173353269@nixpkgs.nixlore.dev>
In-Reply-To: <515258.patch.9a4ece92153b@nixpkgs.nixlore.dev>
References: <515258@nixpkgs.nixlore.dev> <515258.patch.9a4ece92153b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515258#discussion_r3173353269
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/targets.conf b/pkgs/development/compilers/microhs/targets.conf
> @@ -0,0 +1,5 @@
> +[default]
> +cc = "$CC"
> +ccflags = "$CCFLAGS"
> +cclibs = "$CCLIBS"

Who sets these flags? I don't believe they are generally set by stdenv. They allow user intervention, but I don't think that is really desireable if it doesn't match microhs default behavior. Besides we have hammers like this already via `NIX_*FLAGS*`.
