From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Mon, 01 Jun 2026 08:26:33 +0000
Message-ID: <526660.rc3332708536@nixpkgs.nixlore.dev>
In-Reply-To: <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev> <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#discussion_r3332708536
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -74,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      librsvg
>      gdk-pixbuf
>      adwaita-icon-theme
> +    gsettings-desktop-schemas
> +    dconf
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [

`gsettings-desktop-schemas` and `dconf` are added unconditionally, even though the wrapper and most of the GTK/WebKit runtime needs are Linux-specific. This increases closure size for non-Linux platforms and can introduce avoidable platform-specific dependency constraints. Consider moving these into the existing `lib.optionals stdenv.hostPlatform.isLinux [...]` block (or otherwise gating them) so they’re only pulled in on Linux.
