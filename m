From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Cosmic stable 1.0.14
Date: Thu, 28 May 2026 14:40:36 +0000
Message-ID: <524670.c4565196060@nixpkgs.nixlore.dev>
In-Reply-To: <524670@nixpkgs.nixlore.dev>
References: <524670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524670#issuecomment-4565196060
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, so there _is_ an issue. We have a `.git` repository in the `cosmic-idle.cargoDeps.vendorStaging` derivation now. And since the git repository metadata files are not guaranteed to be deterministic, that is the cause behind the inconsistent `cargoHash` being reported.

```
$ nix-build -A cosmic-idle.cargoDeps.vendorStaging
/nix/store/xgfhi6qzfx86iyvvky3qhqd23jwbc819-cosmic-idle-1.0.14-vendor-staging

$ find /nix/store/xgfhi6qzfx86iyvvky3qhqd23jwbc819-cosmic-idle-1.0.14-vendor-staging -name '.git' -type d
/nix/store/xgfhi6qzfx86iyvvky3qhqd23jwbc819-cosmic-idle-1.0.14-vendor-staging/git/2f0b3334914e4ab1b0f3df821eeadd7ad700566f/.git

$ nix build --print-out-paths github:nixos/nixpkgs?rev=20cda6e41556aeced3e60f272a095f984579b2ff#cosmic-idle.cargoDeps.vendorStaging
/nix/store/71mb0mmb9amxn5y1q3kmixvmsx3fam2y-cosmic-idle-1.0.13-vendor-staging

$ find /nix/store/71mb0mmb9amxn5y1q3kmixvmsx3fam2y-cosmic-idle-1.0.13-vendor-staging -name '.git' -type d

```
