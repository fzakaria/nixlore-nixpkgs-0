From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_pdfcpu:_0.12.1_=E2=86=92_0.13.0?=
Date: Tue, 30 Jun 2026 20:53:33 +0000
Message-ID: <536888.rc3501778821@nixpkgs.nixlore.dev>
In-Reply-To: <536888.rc3501409064@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev> <536888.rc3501409064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888#discussion_r3501778821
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

This is necessary to fix the version check, because upstream changed the date format if the input date format given via `main.date` is conformant to [RFC 3339](https://www.rfc-editor.org/rfc/rfc3339.txt).

Would you find the following instead of the sed command more acceptable?
`date -jf '%Y-%m-%dT%H:%M%:SZ' $(cat SOURCE_DATE) +'%Y-%m-%d %H:%M%:S UTC'`

Another path forward would be to use an entirely different date format to write to `SOURCE_DATE`.

What do you prefer or can you think of another solution?
