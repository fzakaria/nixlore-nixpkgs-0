From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Thu, 09 Apr 2026 02:09:22 +0000
Message-ID: <489143.c4210988047@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#issuecomment-4210988047
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the stalwart module has its own `stateVersion`, no other module does this and it is very bizarre to have users set this manually. I ran into this and was quite lost, especially so seeing that [this is the only module to have this](https://search.nixos.org/options?channel=unstable&query=stateVersion).

Users shouldn't be changing their `stateVersion` at all, and the module should track the system one instead. Updating the `stateVersion` can be done manually but typically the user needs to be very careful & thorough in ensuring that nothing breaks once they do so (e.g. they've performed any necessary db migrations).

Frankly I think [75742d2](https://github.com/NixOS/nixpkgs/pull/489143/commits/75742d265e66b37fa9b12b60900f53f0860c09d2) should be reverted or reworked.
