From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Fri, 02 Oct 2026 08:55:38 +0000
Message-ID: <555789.rc4164248332@nixpkgs.nixlore.dev>
In-Reply-To: <555789.rc4115582671@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev> <555789.rc4115582671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#discussion_r4164248332
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
> @@ -46,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # Notifications require that the app bundle be codesigned (beyond the linker-signing that happens automatically for the executable)
> +  postFixup = ''
> +    ${lib.getExe rcodesign} sign "$out/Applications/terminal-notifier.app"

Huh, TIL. Thanks @SuperSandro2000
