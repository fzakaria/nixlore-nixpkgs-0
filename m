From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] libsecret: fix build on darwin
Date: Tue, 06 Oct 2026 21:44:25 +0000
Message-ID: <570906.rc4200735871@nixpkgs.nixlore.dev>
In-Reply-To: <570906.rc4200537215@nixpkgs.nixlore.dev>
References: <570906@nixpkgs.nixlore.dev> <570906.rc4200537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570906#discussion_r4200735871
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
> @@ -128,6 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonBool "gtk_doc" withIntrospection)
>      (lib.mesonBool "tpm2" withTpm2Tss)
>      (lib.mesonOption "bashcompdir" "share/bash-completion/completions")
> +  ]
> +  # interactive test environment relies on dbus-run-session
> +  ++ lib.optionals (stdenv.targetPlatform.isDarwin) [

Just `finalAttrs` is weird with cross unfortunately: https://github.com/NixOS/nixpkgs/issues/272978
