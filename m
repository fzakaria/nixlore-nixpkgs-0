From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Mon, 27 Oct 2025 13:57:42 +0000
Message-ID: <455994.rc2465784777@nixpkgs.nixlore.dev>
In-Reply-To: <455994.patch.1ec0227cc062@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev> <455994.patch.1ec0227cc062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#discussion_r2465784777
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -270,8 +259,19 @@ stdenvNoCC.mkDerivation (
> [...]
> +        lib.generators.toPretty { multiline = false; } curlOpts
> +      }), which is not supported anymore.
> +      - If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
> +        curlOpts = ${lib.strings.escapeNixString (toString curlOpts)};
> +      - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
> +        curlOptsList = [ ${
> +          lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts
> +        } ];'' curlOpts;

Wow, this string construction is incredibly hard to read and review. It's a pure move + `nixfmt`, but I'm getting dizzy making sense of it all. A `let` block would help a lot.
