From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Tue, 28 Jul 2026 13:04:53 +0000
Message-ID: <545592.rc3665716482@nixpkgs.nixlore.dev>
In-Reply-To: <545592.rc3661965827@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev> <545592.rc3661965827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592#discussion_r3665716482
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -32,29 +32,34 @@ symlinkJoin {
> [...]
> +        wrapProgram $out/bin/fcitx5 \
> +          --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
> +          --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
> +          --suffix XDG_DATA_DIRS : "$out/share" \
> +          --suffix PATH : "$out/bin" ${
> +            lib.optionalString (
> +              extraLdLibraries != [ ]
> +            ) ''--suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdLibraries}"''

Yes it can be see, see also #76802
