From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix vsce-sign integrity check
Date: Thu, 02 Jul 2026 09:54:25 +0000
Message-ID: <537736.rc3512110195@nixpkgs.nixlore.dev>
In-Reply-To: <537736.rc3512101017@nixpkgs.nixlore.dev>
References: <537736@nixpkgs.nixlore.dev> <537736.rc3512101017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537736#discussion_r3512110195
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -474,9 +469,11 @@ stdenv.mkDerivation (
> [...]
>            $out/lib/${libraryName}/${executableName}
>        ''
> +      # restore original vsce-sign, which has integrity checks
>        + (lib.optionalString hasVsceSign ''
> +        cp -r ./resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign "$out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
>          patchelf \
> -          --add-needed ${lib.getLib openssl}/lib/libssl.so \
> +          --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \

We don't necessarily, but if openssl ever changes soversion, this will likely break because the API will be broken.
