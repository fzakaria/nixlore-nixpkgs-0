From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 07 Jul 2026 19:21:53 +0000
Message-ID: <537158.rc3539088851@nixpkgs.nixlore.dev>
In-Reply-To: <537158.rc3536569060@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.rc3536569060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3539088851
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -228,6 +228,11 @@ rec {
>      libc = "newlib";
>    };
>  
> +  xtensa-esp-elf = {
> +    config = "xtensa-esp-elf";

Espressif’s cross compiler uses `xtensa-esp-elf` IIRC (recently-ish dropping the `32` like `xtensa-esp32-elf`) (most users will likely be going this route & I am hoping to add it to Nixpkgs).

https://registry.platformio.org/tools/platformio/toolchain-xtensa-esp-elf
https://www.freshports.org/devel/xtensa-esp-elf/

Interestingly, the top search result for `unknown` are getting compiler errors to go away in Clang. …Which does lends validity to the `none` or `unknown` option.

https://github.com/clangd/clangd/issues/2184
https://community.sonarsource.com/t/how-to-get-rid-of-unknown-target-warning/36444

I could see an argument for just supporting both, @alyssais?
