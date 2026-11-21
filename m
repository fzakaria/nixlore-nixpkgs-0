From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: patchelf OpenSSL 3 libraries in vscode for Copilot SDK runtime
Date: Sat, 21 Nov 2026 16:19:11 +0000
Message-ID: <591155.rc4653625565@nixpkgs.nixlore.dev>
In-Reply-To: <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
References: <591155@nixpkgs.nixlore.dev> <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591155#discussion_r4653625565
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -501,6 +501,10 @@ stdenv.mkDerivation (
>            --add-needed ${libglvnd}/lib/libGL.so.1 \
>            --add-needed ${libglvnd}/lib/libEGL.so.1 \
>            $out/lib/${libraryName}/${executableName}
> +
> +        patchelf \
> +          --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
> +          $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/runtime.node

This line breaks for other platforms, such as aarch64-linux.
