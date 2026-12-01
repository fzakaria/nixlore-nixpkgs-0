From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: enable strictDeps, __structuredAttrs, modernize
Date: Tue, 01 Dec 2026 14:10:04 +0000
Message-ID: <595415.rc4755396499@nixpkgs.nixlore.dev>
In-Reply-To: <595415.rc4755283879@nixpkgs.nixlore.dev>
References: <595415@nixpkgs.nixlore.dev> <595415.rc4755283879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595415#discussion_r4755396499
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howard-hinnant-date/package.nix b/pkgs/by-name/ho/howard-hinnant-date/package.nix
> @@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "HowardHinnant";
>      repo = "date";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";

This has been the standard for a few years now. 

If there are two git references with the same name (for example both a branch and a tag with version X.Y.Z) then it's ambiguous as to which git will clone with rev. With tag, it will only clone the tag reference.
