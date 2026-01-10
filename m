From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:20:31 +0000
Message-ID: <478575.rc2678915190@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678626140@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678626140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678915190
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +        ++ lib.optionals forceWayland [
> +          ''--add-flags "\''${WAYLAND_DISPLAY:+-Dawt.toolkit.name=WLToolkit}"''
> +        ];
> +    in
> +    rec {
> +      desktopItem = makeDesktopItem {
> +        name = finalAttrs.pname;
> +        exec = finalAttrs.pname;

It was like this before, but yeah that makes sense. I'll change it.
