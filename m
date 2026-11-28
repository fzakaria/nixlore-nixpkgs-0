From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: patchelf OpenSSL 3 libraries in vscode for Copilot SDK runtime
Date: Sat, 28 Nov 2026 15:44:07 +0000
Message-ID: <591155.rc4727721816@nixpkgs.nixlore.dev>
In-Reply-To: <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
References: <591155@nixpkgs.nixlore.dev> <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591155#discussion_r4727721816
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
> +          $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node

Fails on x86_64-linux.

```
    > checking for references to /build/ in /nix/store/4wcy7ibn08dcdil5nph90ih2fjghv68v-vscode-1.148.0...
       > patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
       > patching script interpreter paths in /nix/store/4wcy7ibn08dcdil5nph90ih2fjghv68v-vscode-1.148.0
       > stripping (with command strip and flags -S -p) in /nix/store/4wcy7ibn08dcdil5nph90ih2fjghv68v-vscode-1.148.0/lib /nix/store/4wcy7ibn08dcdil5nph90ih2fjghv68v-vscode-1.148.0/bin
       > patchelf: getting info about '/nix/store/4wcy7ibn08dcdil5nph90ih2fjghv68v-vscode-1.148.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/runtime.node': No such file or directory
       For full logs, run:
         nix log /nix/store/sybg2w4lnf0hyjz1jbbxcc0a9fmbgayx-vscode-1.148.0.drv
```
