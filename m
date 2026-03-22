From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1/secrets: Fix source values
Date: Sun, 22 Mar 2026 19:46:57 +0000
Message-ID: <501701.c4106864954@nixpkgs.nixlore.dev>
In-Reply-To: <501701@nixpkgs.nixlore.dev>
References: <501701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501701#issuecomment-4106864954
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, original author of #493445 here. Sorry for not reviewing in time.

I did think about the security implications of the pre-refactor and the post-refactor, but it seems like I was under the erroneous assumption that it was best practice that path literals should not be used for specifying the paths to secrets at all. I was assuming that if a user were to set e.g. `boot.initrd.secretPaths."/foo".source = ./bar`, they knew what they were doing and fully intended to copy `./bar` into the store.

As for the fix - I agree with you that it's probably for the best to remove the store-based fallback mechanism entirely, since it goes against the entire point of initrd _secrets_. I think the best way to do this would be to modify the `boot.loader.supportsInitrdSecrets` assertion in `nixos/modules/system/boot/stage-1.nix` to always fail if there is at least one initrd secret and `supportsInitrdSecrets` is false, and additionally remove the fallback code in `nixos/modules/system/boot/stage-1.nix` and `nixos/modules/system/boot/systemd/initrd-secrets.nix`. Gonna make a PR for that as soon as I have time.
