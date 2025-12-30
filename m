From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Tue, 30 Dec 2025 10:18:42 +0000
Message-ID: <473282.rc2652686217@nixpkgs.nixlore.dev>
In-Reply-To: <473282.rc2652509993@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev> <473282.rc2652509993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2652686217
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -174,6 +174,10 @@ in
>          permissions = "u+rx,g+rx,o-rx";
>        };
>  
> +      system.switch.inhibitors = [
> +        cfg.dbusPackage

AFAICT, we simply set `reloadIfChanged` on the dbus service and we reload its config when the derivation changed. So when dbus actually gets upgraded, we don't run the new version at all.
This is often fine, but to me seems to be a bit unexpected, since we give the impression to have switched into a new generation, but actually still run binaries that were carried over from the previous one.

This is why it seems nicer to me to make this explicit and have the user choose to switch under these conditions, or to reboot instead.

I don't mind changing the defaults that we set for this option though if we'd rather maintain the old behaviour, I can then simply add those derivations back in my own config.

I will in any case still write release notes for this change as well.
