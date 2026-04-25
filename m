From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 08:53:04 +0000
Message-ID: <507754.c4318585450@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4318585450
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xilec I tried a macOS Nix build with the cjpais/Handy#1316 patch applied, and it builds successfully on my `aarch64-darwin` and the application works as expected, so thank you for your efforts.

I did need a bit more than just that one-line patch for the Nix/Darwin build though. The important upstream fix is the -parse-as-library flag for `swiftc`, so I included that. But for the Nix build I also patched the build script to respect `SDKROOT` and `SWIFTC`, and to call the Nix-provided `swiftc` directly instead of going through `xcrun`.

In case you want to check what I did to get it working, feel free to refer to my dotfiles repo: https://github.com/totoroot/dotfiles/tree/main/packages/handy. I included some documentation of the necessary adaptations for the Darwin build.

_Disclaimer: An LLM was consulted and helped to apply that patch to get the package build working._
