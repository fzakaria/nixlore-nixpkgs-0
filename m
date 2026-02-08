From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Sun, 08 Feb 2026 14:57:56 +0000
Message-ID: <476718.rc2779368003@nixpkgs.nixlore.dev>
In-Reply-To: <476718.rc2778446345@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev> <476718.rc2778446345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#discussion_r2779368003
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnxcmp/test.nix b/pkgs/by-name/rn/rnxcmp/test.nix
> @@ -0,0 +1,142 @@
> [...]
> +  files-unzipped = unzip files;
> +
> +  # Convert the file from CompactRINEX format to RINEX
> +  file-rnx = runCommand "file-rnx" { } ''
> +    mkdir "$out"
> +    unset PATH
> +    '${lib.getExe' rnxcmp "CRX2RNX"}' '${files-unzipped}/${file-1-name}.crx' - > "$out/${file-1-name}.rnx"
> +    '${assert-dir-not-empty}' "$out"

I prefer having a clear error message instead of a build that fails without saying why or even in what line of bash the error occured, so I would really like to keep the `echo`. I  tried using your code in the `if` statement (`if ! [[ -e $1/* ]]; then`) instead of my convoluted code but ShellCheck told me not to do that: https://www.shellcheck.net/wiki/SC2144. The bottom of said page links to https://mywiki.wooledge.org/BashFAQ/004, which has a different suggestion for how to check if a directory contains any files, so I used that instead.
