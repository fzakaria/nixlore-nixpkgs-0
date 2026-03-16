From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ufbt: init at 0.2.6
Date: Mon, 16 Mar 2026 23:02:16 +0000
Message-ID: <498413.rc2943467683@nixpkgs.nixlore.dev>
In-Reply-To: <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev> <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413#discussion_r2943467683
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set FBT_NOENV 1"
> +    "--set UFBT_SDK_PATH ${flipper-sdk}"
> +    "--set UFBT_OPENOCD ${lib.getBin openocd}/bin/openocd"
> +    "--set UFBT_DFUUTIL ${lib.getBin dfu-util}/bin/dfu-util"
> +    "--set UFBT_CLANGD ${lib.getBin llvmPackages.clang-unwrapped}/bin/clangd"
> +    "--set UFBT_PROTOC ${lib.getBin protobuf}/bin/protoc"
> +    "--set UFBT_HEATSHRINK ${lib.getBin heatshrink}/bin/heatshrink"

```suggestion
    "--set UFBT_OPENOCD ${lib.getExe openocd}"
    "--set UFBT_DFUUTIL ${lib.getExe dfu-util}"
    "--set UFBT_CLANGD ${lib.getExe llvmPackages.clang-unwrapped}"
    "--set UFBT_PROTOC ${lib.getExe protobuf}"
    "--set UFBT_HEATSHRINK ${lib.getExe heatshrink}"
```
If any is missing `meta.mainProgram`, feel welcome to add it in a seperate preceeding commit
