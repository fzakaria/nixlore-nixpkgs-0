From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: 257.7 -> 257.8 update fails to start `systemd-hostnamed.socket`; breaking hostname resolution over varlink
Date: Mon, 06 Oct 2025 10:37:51 +0000
Message-ID: <449092.c3370968414@nixpkgs.nixlore.dev>
In-Reply-To: <449092@nixpkgs.nixlore.dev>
References: <449092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449092#issuecomment-3370968414
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible fix is to mark the service as `notSocketActivated` https://github.com/NixOS/nixpkgs/pull/359724

but I feel like we need something better here.  I feel like maybe we should just stop restarting socket units on `nixos-rebuild switch` altogether and just tell people to reboot when we see a socket changed.
