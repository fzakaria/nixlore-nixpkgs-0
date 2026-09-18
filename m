From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Fri, 18 Sep 2026 01:26:30 +0000
Message-ID: <535029.rc4042929729@nixpkgs.nixlore.dev>
In-Reply-To: <535029.patch.08699b49e7ff@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev> <535029.patch.08699b49e7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#discussion_r4042929729
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -56,42 +59,59 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    wayland-protocols
> +  ]);
> +
> +  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export PATH="${qt6.qtbase}/bin:$PATH"
> +  '';
> +
> +  postPatch = ''

issue (blocking): This drops the existing `xkeyboard_config` path substitution, regressing Linux keyboard-language detection on NixOS. Upstream then looks for `evdev.xml` under `/usr/local/share` or `/usr/share`; when neither exists, the parser returns empty language/layout results. Please retain the `xkeyboard_config` argument and the substitution in `AppUtilUnix.cpp`.

Checked against [the packaged path lookup](https://github.com/deskflow/deskflow/blob/v1.26.0/src/lib/deskflow/unix/AppUtilUnix.cpp#L48-L51) and [the parser's missing-file handling](https://github.com/deskflow/deskflow/blob/v1.26.0/src/lib/deskflow/unix/X11LayoutsParser.cpp#L60-L64). Source-verified; I have not runtime-tested the restoration on Linux.
