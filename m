From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Wed, 12 Aug 2026 20:27:55 +0000
Message-ID: <541119.rc3770079942@nixpkgs.nixlore.dev>
In-Reply-To: <541119.rc3683271446@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.rc3683271446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3770079942
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    changelog = "https://github.com/66HEX/frame/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "frame";
> +    maintainers = [ lib.maintainers._66HEX ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

lib.platforms.linux also includes architectures such as i686, ARMv5/6/7, MIPS, PowerPC, RISC-V, and s390. Frame currently defines Linux setup targets only for x86_64 and aarch64, and these are the only architectures on which the package has been built and tested. In particular, one of the enabled tests expects a setup target to exist and would fail on the other architectures. I would therefore prefer to keep the explicit platform list until additional architectures are supported and verified.
