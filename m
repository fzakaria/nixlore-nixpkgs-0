From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limine now allows fractional timeouts - nixpkgs timeout option can only be an int
Date: Sat, 04 Jul 2026 17:09:41 +0000
Message-ID: <538438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538438
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fractional timeouts have now been allowed by limine since 12.3.0: https://github.com/Limine-Bootloader/Limine/blob/86571eda1a5f1df0a3225f6a6232c8b90dd66970/ChangeLog#L94

our nixpkgs option for the timeout only allows integer values. this means that setting the timeout to a value less than 1 is not currently possible without disabling the below module, and re-creating it with a different type

https://github.com/NixOS/nixpkgs/blob/282544020eaab5f3d221325486504bfaeca5821e/nixos/modules/system/boot/loader/loader.nix#L14

my current workaround is below: 
https://gitlab.com/fazzi/nixohess/-/blob/24a2f9939dc8d825963285bbfb8c740bb80d3ff5/modules/core/limine.nix#L9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538438
