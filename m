From: "wlritchi" <wlritchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 12:25:26 +0000
Message-ID: <446714.c3606619200@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3606619200
X-GitHub-Login: wlritchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to solve it by applying `buildFHSEnv`. Could you please help me test to see if any other plugins can't run? I'm not very familiar with Atlassian plugins here.

It seems like this commit breaks compatibility with macOS, due to a dependency on `glibc-nolibgcc-2.40-66` which isn't available on `aarch64-darwin`. I found [a few](https://github.com/nix-community/home-manager/issues/7352) [other](https://github.com/NixOS/nixpkgs/issues/330735) [cases](https://github.com/NixOS/nixpkgs/issues/272016) of Nix users hitting this kind of compat error, often related to FHS.

It looks like [`buildFHSEnv` is Linux-only](https://discourse.nixos.org/t/buildfhsuserenv-not-supported-on-aarch64-darwin/22490/2?u=n8henrie). If `buildFHSEnv` ends up being required to fix some functionality, is there a clean way to make this package only use it on Linux , so users on other platforms get at least partial support?
