From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: patchelf OpenSSL 3 libraries in vscode for Copilot SDK runtime
Date: Tue, 24 Nov 2026 14:59:07 +0000
Message-ID: <591155.rc4681916748@nixpkgs.nixlore.dev>
In-Reply-To: <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
References: <591155@nixpkgs.nixlore.dev> <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591155#discussion_r4681916748
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -502,6 +502,16 @@ stdenv.mkDerivation (
>            --add-needed ${libglvnd}/lib/libEGL.so.1 \
>            $out/lib/${libraryName}/${executableName}
>        ''
> +      + (lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
> +        patchelf \
> +        --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
> +        $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/runtime.node

```suggestion
        patchelf --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
          $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/runtime.node
```

I think we can indent like this.
