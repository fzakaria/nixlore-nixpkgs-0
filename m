From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Wed, 30 Sep 2026 10:33:39 +0000
Message-ID: <555789.rc4143618496@nixpkgs.nixlore.dev>
In-Reply-To: <555789.rc4115582671@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev> <555789.rc4115582671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#discussion_r4143618496
X-GitHub-Login: DimitarNestorov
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

Added to `nativeBuildInputs`: https://github.com/NixOS/nixpkgs/pull/555789/commits/d67c6f2090750e686c66054cd74960d1de935561
