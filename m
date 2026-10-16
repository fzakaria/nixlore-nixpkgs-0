From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: replace deprecated --replace
Date: Fri, 16 Oct 2026 15:59:58 +0000
Message-ID: <574762.rc4296627592@nixpkgs.nixlore.dev>
In-Reply-To: <574762.patch.0acf71d85a84@nixpkgs.nixlore.dev>
References: <574762@nixpkgs.nixlore.dev> <574762.patch.0acf71d85a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574762#discussion_r4296627592
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
> @@ -287,8 +287,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    + ''
>      # Fix tests
>      for f in $(grep -R --files-with-matches "2002-11-25") ; do
> -      substituteInPlace $f --replace "2002-11-25" "1980-01-02"
> -      substituteInPlace $f --replace "00:37:42" "00:00:00"
> +      substituteInPlace $f --replace-fail "2002-11-25" "1980-01-02"
> +      substituteInPlace $f --replace-quiet "00:37:42" "00:00:00"

If the 2nd --replace line doesn't work/match anymore, I'd rather see a commit that fixes the pattern, or simply removes the line, if the idea of that substitution is wrong these days.
