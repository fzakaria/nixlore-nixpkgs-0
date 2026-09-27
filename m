From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Sun, 27 Sep 2026 13:49:24 +0000
Message-ID: <555789.rc4115582671@nixpkgs.nixlore.dev>
In-Reply-To: <555789.patch.d67c6f209075@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev> <555789.patch.d67c6f209075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#discussion_r4115582671
X-GitHub-Login: SuperSandro2000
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

```suggestion
    rcodesign sign "$out/Applications/terminal-notifier.app"
```
This belongs to nativeBuildInputs
