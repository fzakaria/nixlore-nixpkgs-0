From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_pdfcpu:_0.12.1_=E2=86=92_0.13.0?=
Date: Wed, 01 Jul 2026 05:53:07 +0000
Message-ID: <536888.rc3503564688@nixpkgs.nixlore.dev>
In-Reply-To: <536888.rc3501409064@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev> <536888.rc3501409064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888#discussion_r3503564688
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
> @@ -77,9 +77,9 @@ buildGoModule (finalAttrs: {
>        if stdenv.hostPlatform.isDarwin then "Library/Application Support" else ".config"
>      }"/pdfcpu
>      versionOutput="$($out/bin/pdfcpu version)"
> -    for part in ${finalAttrs.version} $(cat COMMIT | cut -c1-8) $(cat SOURCE_DATE); do
> +    for part in ${finalAttrs.version} $(cut -c1-8 COMMIT) "$(sed -e 's/T/ /;s/Z/ UTC/' SOURCE_DATE)"; do

Yes, in the initial version of this PR I tried to change the input date format to the date changed output format, but ran quoting into issues to properly quote/escape the blank spaces.
So if you believe that is the best way forward changing to an entirely different date format without blank spaces might be best.
Yet I'd appreciated if you consider the following argument: Upstream changed the default output format when reporting the build date so there is reason to be had to also change the test that checks the version output, even if it means adding complexity to the check.
Happy to find less "hacky" solution, like the proposed `date` based approach.
That said I will follow and respect your guidance and maintainership of the pdfcpu nixpkgs to resolve this 🙂
