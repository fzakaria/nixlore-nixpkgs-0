From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Tue, 28 Apr 2026 08:28:54 +0000
Message-ID: <514206.c4333576351@nixpkgs.nixlore.dev>
In-Reply-To: <514206@nixpkgs.nixlore.dev>
References: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206#issuecomment-4333576351
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report. Good to see that `ProtectHome` works ;). For the solution I think there are two options:
- Let the end user fix it
- Fix it in the module

For point one there are two options I believe:
- Override `ProtectHome`
- Bindmount the directory in home to `/var/lib/qbittorrent`

If `ProtectHome` gets removed from the module it does impact all users that currently use a folder outside of home. Personally I would prefer that home stays protected. The most simple solution imo is to leave the module as is and use one of the two workarounds. That way all other users still benefit from `ProtectHome`. 

But I'm curious what'd be your preferred solution.
