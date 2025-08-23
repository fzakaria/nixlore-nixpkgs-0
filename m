From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use nss-esr (3.112.x) for 140esr (and older)
Date: Sat, 23 Aug 2025 10:43:23 +0000
Message-ID: <436130.rc2295723635@nixpkgs.nixlore.dev>
In-Reply-To: <436130.patch.0d30edcec60c@nixpkgs.nixlore.dev>
References: <436130@nixpkgs.nixlore.dev> <436130.patch.0d30edcec60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436130#discussion_r2295723635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -577,7 +577,7 @@ buildStdenv.mkDerivation {
>        xorg.xorgproto
>        zlib
>        (
> -        if (lib.versionAtLeast version "129") then nss_latest else nss_esr # 3.90
> +        if (lib.versionAtLeast version "141") then nss_latest else nss_esr # 3.90

```suggestion
        if (lib.versionAtLeast version "141") then nss_latest else nss_esr # 3.112
```

or we drop the comment entirely.
