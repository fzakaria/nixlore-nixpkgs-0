From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moneydance: Allow overriding the JVM
Date: Wed, 03 Sep 2025 13:51:23 +0000
Message-ID: <439592.rc2319055846@nixpkgs.nixlore.dev>
In-Reply-To: <439592.rc2318908789@nixpkgs.nixlore.dev>
References: <439592@nixpkgs.nixlore.dev> <439592.rc2318908789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439592#discussion_r2319055846
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -4,15 +4,17 @@
>    buildPackages,
>    fetchzip,
>    makeWrapper,
> +  glib,
>    openjdk23,
> +  clientJdk ? openjdk23.override { enableJavaFX = true; },

Thanks for reviewing. My memory of when I first added the package in #283860 a year-and-a-half ago is that:

1. Moneydance only works if the JDK has JavaFX support
2. OpenJDK and Zulu in nixpkgs don't enable JavaFX by default
3. Some other JDKs in nixpkgs (e.g. JetBrains) do
