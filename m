From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Thu, 23 Apr 2026 10:02:16 +0000
Message-ID: <489889.c4303484439@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-4303484439
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @jopejoe1 i used a `deferredModule` now, and mapped their definitions into the the imports of the nixpkgs eval modules. I could not figure out how to use `mkDefinition` as proposed.

Used `apply` to hide the `deferredModule` so `config.nixpkgs.config` still works. - But i think we should maybe deprecate that in favor of `pkgs.config`? So we get rid of the `apply` and possibly the definition forwarding. Just using a native `deferredModule`
