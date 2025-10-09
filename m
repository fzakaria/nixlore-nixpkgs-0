From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: support `hunks` option
Date: Thu, 09 Oct 2025 18:38:32 +0000
Message-ID: <450207.rc2417662382@nixpkgs.nixlore.dev>
In-Reply-To: <450207.rc2416622191@nixpkgs.nixlore.dev>
References: <450207@nixpkgs.nixlore.dev> <450207.rc2416622191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450207#discussion_r2417662382
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -90,6 +91,10 @@ lib.throwIfNot (excludes == [ ] || includes == [ ])
>            -p1 \
>            ${toString (map (x: "-x ${lib.escapeShellArg x}") excludes)} \
>            ${toString (map (x: "-i ${lib.escapeShellArg x}") includes)} \
> +          ${
> +            lib.optionalString (hunks != [ ])
> +              "-# ${lib.escapeShellArg (lib.concatMapStringsSep "," toString hunks)}"

`hunks = [ 1 ]` is certainly shorter than ` hunks = [ "1" ]` though, if you don't need the range syntax.
