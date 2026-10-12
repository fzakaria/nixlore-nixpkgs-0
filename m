From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 12 Oct 2026 04:45:15 +0000
Message-ID: <556193.rc4244743762@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4244457273@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4244457273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4244743762
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +      sha256,
> +      buildVersion ? null,
> +    }:
> +    let
> +      xip = "Xcode_" + release + ".xip";
> +      version = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" release);
> +      downloadCommand =
> +        "xcodebuild -downloadComponent metalToolchain -exportPath /tmp/MetalExport/"

https://github.com/trymirai/uzu/blob/d76d468a1898cacc9c4920accf8f5ff099967107/flake.nix#L80
