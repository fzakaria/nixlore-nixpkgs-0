From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/network-interfaces: remove network-setup"
Date: Mon, 13 Apr 2026 13:28:34 +0000
Message-ID: <509378.c4236735335@nixpkgs.nixlore.dev>
In-Reply-To: <509378@nixpkgs.nixlore.dev>
References: <509378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509378#issuecomment-4236735335
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is likely to cause more problems: there isn't just network-interfaces.nix using .device unit to start services in stage-2. wpa_supplicant and hostapd could probably be affected too. From a quick grep I also see infnoise, freefall, consul, virtualbox-host are doing this.

Looking through those, freefall and virtualbox-host are the only ones actually doing this. Note the issue is specifically `wantedBy = [ "foo.device" ];`, not `bindsTo = [ "foo.device" ];`. It's the reverse dep trick that doesn't work; a regular dep like `wants`, `requires`, or `bindsTo` is fine and generally what device units are supposed to be for.
