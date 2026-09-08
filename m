From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Tue, 08 Sep 2026 06:49:25 +0000
Message-ID: <558401.rc3955110370@nixpkgs.nixlore.dev>
In-Reply-To: <558401.rc3903469279@nixpkgs.nixlore.dev>
References: <558401@nixpkgs.nixlore.dev> <558401.rc3903469279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401#discussion_r3955110370
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -7,6 +7,24 @@
> [...]
> +    edition = "*";
> +    sw_edition = "*";
> +    target_sw = "*";
> +    target_hw = "*";
> +    language = "*";
> +    other = "*";
> +    update = "*";
> +  };

Good points. I agree that the current design is not the prettiest.
I initially used something similar to your version with `lib.meta.cpeFullVersionWithVendor`, but was not totally happy for some reason. But after further thinking, I think I like your version better, and it's incidentally also the same approach I used in #559906.
I think I'd like to keep a common `gstreamerCpeParts` simply because all packages that use it are kind of considered the same package from a CPE point of view. I think having it in passthru would help signifying it's not coincidentally the same.
