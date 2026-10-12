From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 12 Oct 2026 03:32:30 +0000
Message-ID: <556193.rc4244457273@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4244457273
X-GitHub-Login: reckenrode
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

Is it possible to determine from where `xcodebuild` downloads the Metal toolchain and fetch it ourselves? That wouldn’t change the unfree nature of this, but it would make things easier for users.
