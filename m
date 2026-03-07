From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Sat, 07 Mar 2026 16:45:28 +0000
Message-ID: <497181.rc2900052616@nixpkgs.nixlore.dev>
In-Reply-To: <497181.patch.624509126271@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.patch.624509126271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2900052616
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ryota2357 ];
> +    mainProgram = "pkl-lsp";
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode # mitm cache
> +    ];

nit: there are natives in the `mitmCache`, hence `binaryNativeCode` may also be warranted
```ShellSession
$ gh pr checkout 497181 && find $(nix-build -A pkl-lsp.mitmCache) -type l -name '
*.jar' -exec unzip -l {} \; | rg '\.so$'
From https://github.com/nixos/nixpkgs
 * branch                      refs/pull/497181/head -> FETCH_HEAD
Already up to date.
   123384  02-22-2023 22:32   com/sun/jna/linux-x86/libjnidispatch.so
   134447  02-22-2023 22:32   com/sun/jna/linux-x86-64/libjnidispatch.so
   130788  02-22-2023 22:15   com/sun/jna/linux-arm/libjnidispatch.so
   139472  02-22-2023 22:19   com/sun/jna/linux-armel/libjnidispatch.so
   162288  02-22-2023 22:12   com/sun/jna/linux-aarch64/libjnidispatch.so
   127724  02-22-2023 22:29   com/sun/jna/linux-ppc/libjnidispatch.so
   145072  02-22-2023 22:25   com/sun/jna/linux-ppc64le/libjnidispatch.so
   144056  02-22-2023 22:22   com/sun/jna/linux-mips64el/libjnidispatch.so
   374632  02-23-2023 18:17   com/sun/jna/linux-loongarch64/libjnidispatch.so
   136976  02-22-2023 22:32   com/sun/jna/linux-s390x/libjnidispatch.so
   100064  10-31-2023 21:58   com/sun/jna/linux-riscv64/libjnidispatch.so
   172040  02-23-2023 20:13   com/sun/jna/sunos-x86/libjnidispatch.so
   172040  02-23-2023 20:12   com/sun/jna/sunos-x86-64/libjnidispatch.so
   164736  02-23-2023 20:06   com/sun/jna/sunos-sparc/libjnidispatch.so
   164736  02-23-2023 20:02   com/sun/jna/sunos-sparcv9/libjnidispatch.so
   109718  02-23-2023 21:27   com/sun/jna/freebsd-x86/libjnidispatch.so
   121307  02-23-2023 21:26   com/sun/jna/freebsd-x86-64/libjnidispatch.so
   108073  02-23-2023 21:38   com/sun/jna/openbsd-x86/libjnidispatch.so
   122942  02-23-2023 21:34   com/sun/jna/openbsd-x86-64/libjnidispatch.so
    77859  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/aarch64/liblz4-java.so
   203408  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/amd64/liblz4-java.so
    68840  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/i386/liblz4-java.so
   209016  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/ppc64le/liblz4-java.so
    89200  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/s390x/liblz4-java.so
   516677  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/win32/amd64/liblz4-java.so
    12100  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/FreeBSD/x86/libjansi.so
    15308  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/FreeBSD/x86_64/libjansi.so
    22232  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/arm/libjansi.so
    15952  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/arm64/libjansi.so
    15068  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/armv6/libjansi.so
    12236  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/armv7/libjansi.so
    18064  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/ppc64/libjansi.so
    17580  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/x86/libjansi.so
    15800  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/x86_64/libjansi.so
    77859  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/aarch64/liblz4-java.so
   203408  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/amd64/liblz4-java.so
    68840  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/i386/liblz4-java.so
   209016  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/ppc64le/liblz4-java.so
    89200  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/linux/s390x/liblz4-java.so
   516677  02-01-1980 00:00   org/jetbrains/kotlin/net/jpountz/util/win32/amd64/liblz4-java.so
    12100  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/FreeBSD/x86/libjansi.so
    15308  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/FreeBSD/x86_64/libjansi.so
    22232  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/arm/libjansi.so
    15952  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/arm64/libjansi.so
    15068  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/armv6/libjansi.so
    12236  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/armv7/libjansi.so
    18064  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/ppc64/libjansi.so
    17580  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/x86/libjansi.so
    15800  02-01-1980 00:00   org/jetbrains/kotlin/org/fusesource/jansi/internal/native/Linux/x86_64/libjansi.so

```
</details
