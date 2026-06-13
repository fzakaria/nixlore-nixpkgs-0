From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:08:40 +0000
Message-ID: <531249.rc3407524648@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407524648
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -50,50 +55,64 @@ let
> [...]
> +          chmod +x $out/bin/charles
> +
> +          runHook postInstall
> +        '' else ''
> +          runHook preInstall
> +
> +          makeWrapper ${jdk}/bin/java $out/bin/charles \
> +            --add-flags "-Xmx1024M -Dcharles.config='~/.charles.config' ${lib.optionalString (lib.versionOlder version "5.0") "-jar $out/share/java/charles.jar"} ${lib.optionalString (lib.versionAtLeast version "5.0") "-XX:+UseZGC -Djava.library.path='$out/share/java' --add-opens java.base/sun.security.ssl=com.charlesproxy --add-opens java.desktop/java.awt.event=com.charlesproxy --add-opens java.base/java.io=com.charlesproxy --add-modules com.jthemedetector,com.formdev.flatlaf --module-path '$out/share/java' -m com.charlesproxy"}"

`mainProgram` is now part of `meta`, but the installed executable name is hardcoded to `$out/bin/charles`. This makes `meta.mainProgram` potentially inaccurate and prevents consumers from overriding the entrypoint name. Use `${mainProgram}` consistently when creating the wrapper (and ensure any other references like desktop items align with it).
