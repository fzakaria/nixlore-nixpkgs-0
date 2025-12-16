From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Tue, 16 Dec 2025 09:11:47 +0000
Message-ID: <459002.rc2622431277@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.bac6125f3e89@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.bac6125f3e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2622431277
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +          #include <stdio.h>
> +          int main() {
> +            printf("Hello World!\n");
> +            return 0;
> +          }
> +          EOF
> +          gcc \
> +            -Wl,--dynamic-linker=${result}/lib/ld-linux.so.2 \

The linker filename seems to vary by platform. For i686-linux this is correct, and for x86_64 it seems to "ld-linux-x86-64.so.2". It looks like down the line, `pkgs/build-support/bintools-wrapper/default.nix` handles this logic.
