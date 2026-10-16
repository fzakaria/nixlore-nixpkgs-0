From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuvio-desktop: init at 0.1.39-alpha, nuvio-engine: init at 0.1.7
Date: Fri, 16 Oct 2026 12:12:16 +0000
Message-ID: <543092.rc4294514215@nixpkgs.nixlore.dev>
In-Reply-To: <543092.rc4294387603@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev> <543092.rc4294387603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092#discussion_r4294514215
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio-desktop/package.nix b/pkgs/by-name/nu/nuvio-desktop/package.nix
> @@ -0,0 +1,207 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchurl,
> +  gradle_9,
> +  jdk17_headless,
> +  jre25_minimal,

jdk17 is only needed during build due to one of the deps hard failing on other versions during build

at runtime, this uses latest jre with unnecessary parts stripped

so in theory if pulling from cache this actually should produce a smaller closure
