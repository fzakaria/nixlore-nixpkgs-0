From: "mcminnra" <mcminnra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Tue, 15 Sep 2026 19:33:37 +0000
Message-ID: <547255.rc4019473408@nixpkgs.nixlore.dev>
In-Reply-To: <547255.rc3972300265@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.rc3972300265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r4019473408
X-GitHub-Login: mcminnra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

Coming back to this

We're going to need to wait on Darwin integration for a few months. Probably better to land the linux builds first in this PR and then Darwin later

**tl;dr**

Current Mac builds of the Jagex Launcher are only compiled for Intel macs (Basically pre 2020-ish) and made runnable using Apple's Rosetta runtime. I'm not a Rosetta expert, but it is essentially a translation layer that makes x86 builds runnable on aarch64. 

We could, in theory, create a flake that configures the app with Rosetta, but from my exploration, the nix implementation seems a little finicky to get working correctly. It requires the user to set some not-so-obvious settings, plus Apple is dropping it from newer MacOS versions (https://developer.apple.com/news/?id=w5ngl9k2)

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/rosetta.nix

However, it looks like Jagex is just going to create some aarch64 builds, so probably less headache to just wait for that. 
https://secure.runescape.com/m=news/checking-in-jagex-launcher-on-mac?oldschool=1
