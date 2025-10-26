From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Sun, 26 Oct 2025 05:27:56 +0000
Message-ID: <454884.c3448030307@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3448030307
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant In relation, I think such issue arises it's due to how factor modules are written. facter's module for settings Nixpkgs system looks like this:

https://github.com/NixOS/nixpkgs/blob/75762615e96b1a7f172dcdadf62aa9f3aebedf7b/nixos/modules/hardware/facter/system.nix#L10-L14

Meanwhile `readOnlyPkgs` module ensures such options are readonly by defining these nixpkgs options and setting their values, unfortunately above code, despite the attempt to set `nixpkgs.hostPlatform` only if facter was used, doesn't work in the NixOS module system, as the innocent `lib.mkIf`, even if not applied, will still cause the module system to think it's applying a value, causing redeclaration errors.
