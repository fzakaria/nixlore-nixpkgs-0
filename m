From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iwd: iwd should load pkcs8_key_parser kernel module
Date: Tue, 06 Oct 2026 14:45:03 +0000
Message-ID: <564013.c6018779152@nixpkgs.nixlore.dev>
In-Reply-To: <564013@nixpkgs.nixlore.dev>
References: <564013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564013#issuecomment-6018779152
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ^ this appears to be an issue with our kernel? have just tested on fedora using the same private key and it does not happen... is there any other modules that might be necessary?

This is more of an iwd installation issue.

The usual iwd packaging installs a file (appears as `usr/lib/modules-load.d/pkcs8.conf` in the Arch Linux package) which configures loading the module on startup. This is disregarded by nix and not accounted for in the NixOS module, which is targeted by the PR I created.

It's also documented on the ArchWiki (https://wiki.archlinux.org/title/Iwd#Error_loading_client_private_key), that a freshly installed iwd fails EAP-TLS without rebooting, precisely since the module isn't loaded.
