From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: auto_connect fails due to missing $MULLVAD_RESOURCE_DIR
Date: Sun, 09 Aug 2026 14:31:49 +0000
Message-ID: <533367.c5232038917@nixpkgs.nixlore.dev>
In-Reply-To: <533367@nixpkgs.nixlore.dev>
References: <533367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533367#issuecomment-5232038917
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. We have relays.json on `pkgs.mullvad-vpn`. I didn't expect the daemon to need them. I guess the solution here is to copy over the file and maybe have them in both derivations? Or maybe it's just needed in `pkgs.mullvad`?

I think only the daemon needs that file; locally I could see that `${pkgs.mullvad-vpn}/bin/mullvad-daemon` exports `MULLVAD_RESOURCE_DIR` for `.mullvad-daemon-wrapped`. Yet I could not find where it happens. I had searched `repo:NixOS/nixpkgs MULLVAD_RESOURCE_DIR` but to no avail.
