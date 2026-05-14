From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plezy: add opt-in workaround for aarch64-linux 16K page size bug
Date: Thu, 14 May 2026 15:06:57 +0000
Message-ID: <519986.rc3242282355@nixpkgs.nixlore.dev>
In-Reply-To: <519986.rc3242217866@nixpkgs.nixlore.dev>
References: <519986@nixpkgs.nixlore.dev> <519986.rc3242217866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519986#discussion_r3242282355
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -102,6 +104,26 @@ let
>        substituteInPlace linux/CMakeLists.txt \
>          --replace-fail "URL https://github.com/simdutf/simdutf/releases/download/v6.4.2/singleheader.zip" \
>                         "URL file://${simdutf}"
> +    ''
> +    + lib.optionalString use16kPagesizeWorkaround ''

I believe the bug is specific to 16K page size kernels rather than all aarch64-linux. Raspberry Pi and most other aarch64 devices use 4K and are likely unaffected, though I haven't been able to test this.
Because the workaround hardcodes the app to use a bundled NotoSans asset, it overrides the user's system font. Making it automatic would apply this to users where Plezy already works fine, which seems unnecessary. Happy to let you decide though.
