From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: add xdotool to rpath so mouse click injection works on X11
Date: Mon, 28 Sep 2026 19:45:16 +0000
Message-ID: <567486.rc4126350314@nixpkgs.nixlore.dev>
In-Reply-To: <567486.patch.2eb492dfe96c@nixpkgs.nixlore.dev>
References: <567486@nixpkgs.nixlore.dev> <567486.patch.2eb492dfe96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567486#discussion_r4126350314
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -135,7 +135,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    patchelf --add-rpath "${libayatana-appindicator}/lib" "$out/lib/rustdesk/rustdesk"
> +    patchelf --add-rpath "${libayatana-appindicator}/lib:${xdotool}/lib" "$out/lib/rustdesk/rustdesk"

Use `lib.makeLibraryPath` for this.
