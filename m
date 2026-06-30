From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_pdfcpu:_0.12.1_=E2=86=92_0.13.0?=
Date: Tue, 30 Jun 2026 20:57:38 +0000
Message-ID: <536888.rc3501802923@nixpkgs.nixlore.dev>
In-Reply-To: <536888.rc3501411865@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev> <536888.rc3501411865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888#discussion_r3501802923
X-GitHub-Login: doronbehar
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
>        if [[ ! "$versionOutput" =~ "$part" ]]; then
> -          echo version output did not contain expected part $part . Output was:
> +          echo "version output did not contain expected part \"$part\". Output was:"

> I think the double quotes around `$part` are helpful when trying to debug the output to check whether `$part` is pre- or suffixed with blank space. Happy to remove the outer double quotes, that I added for consistency with the line that follows.

OK I see, thanks. Let's keep it this way.
