From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 01 Jun 2026 23:03:19 +0000
Message-ID: <513864.rc3337642236@nixpkgs.nixlore.dev>
In-Reply-To: <513864.rc3293611307@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.rc3293611307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3337642236
X-GitHub-Login: booxter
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

It is already the same toolchain if build platform is the same as host platform, see above:

```nix
  chromiumToolchain =
    if stdenv.hostPlatform.isLinux then
      "//build/toolchain/linux/unbundle:default"
    else if stdenv.hostPlatform.isDarwin then
      "//build/toolchain/mac:clang_${darwinToolchainArch}"
    else
      throw "unsupported platform for pdfium";
  chromiumHostToolchain =
    if stdenv.hostPlatform.isLinux && stdenv.buildPlatform != stdenv.hostPlatform then
      "//build/toolchain/linux/unbundle:host"
    else
      chromiumToolchain;
```

---

As to whether we should **only** have `host_toolchain` for cross build, my reading of the linked document is that you are supposed to append / override what is documented in the first, non-cross case. It says `To cross-compile (not fully tested), add the following:`, not `set the following`.

And my reading of [the build instructions](https://chromium.googlesource.com/chromium/src/+/6488187212e7e2f1c1decb5dcf72d4fce888428a/build/config/BUILDCONFIG.gn#298) suggest that if we'd only set host but not custom, then we'd fall back to default.

---

I will update the comment here to be a bit more explicit about the fact that for non-cross these are same toolchains. Let me know if there's more to patch here. And thanks for the detailed review of the code, appreciate the care.
