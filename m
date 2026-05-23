From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sat, 23 May 2026 23:19:07 +0000
Message-ID: <513864.rc3293611307@nixpkgs.nixlore.dev>
In-Reply-To: <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3293611307
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
> @@ -0,0 +1,707 @@
> [...]
> +  gnFlags = [
> +    # Build a release-style shared library rather than GN's default
> +    # unofficial debug configuration.
> +    "is_debug=false"
> +
> +    # Pick the Chromium toolchain that matches the host platform.
> +    "custom_toolchain=\"${chromiumToolchain}\""
> +    "host_toolchain=\"${chromiumHostToolchain}\""

Reading the instructions in \[1\] it sounds like `host_toolchain` is actually supposed to be set to the same value as `custom_toolchain` (i.e. ending with `:default` rather than `:host`) except for a special cross-compilation case where you'd only set `host_toolchain` ... ?

\[1\] https://chromium.googlesource.com/chromium/src/+/6488187212e7e2f1c1decb5dcf72d4fce888428a/build/toolchain/linux/unbundle/#usage
