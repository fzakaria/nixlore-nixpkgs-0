From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sun, 25 Oct 2026 15:29:26 +0000
Message-ID: <578530.rc4371349441@nixpkgs.nixlore.dev>
In-Reply-To: <578530.patch.9b9ad1b47caf@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev> <578530.patch.9b9ad1b47caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530#discussion_r4371349441
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -307,7 +307,13 @@ lib.extendMkDerivation {
> [...]
>                  if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
> -                  if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
> +                  # Skip `$dir` only if it has no Go files for this platform.
> +                  # A transitive import with no Go files is an error.
> +                  local absDir
> +                  absDir="$(cd "$dir" 2>/dev/null && pwd)"
> +                  if ! echo "$OUT" \
> +                    | sed -nE 's/.*(no( buildable| non-test)?|build constraints exclude all) Go (source )?files in //p' \

I have a question, what is this regex doing? Is it including the go files no matter what are the build constraints? Why do we have this regex in the first place? You wrote in https://github.com/NixOS/nixpkgs/pull/578836 this:

> On other platforms a transitive import has no Go files, thus buildGoModule skips the package and does not show an error.

But why does it do it? This feels like an unnatural behavior.
