From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/docker-rootless.nix: Docker fails to start in rootless mode
Date: Wed, 11 Mar 2026 04:03:40 +0000
Message-ID: <498639.c4036126016@nixpkgs.nixlore.dev>
In-Reply-To: <498639@nixpkgs.nixlore.dev>
References: <498639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498639#issuecomment-4036126016
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using up to date nixos-unstable and now I tried this with SDDM on ~~both stable (25.11) and~~ master branch (26.05; had to because of a SDDM fix) and it too gives that error just for `sddm`.

I checked and the `sddm` user is marked as system one. Will try to use subuid ranges now.

Update:
Marking `gdm-greeter` as system user didn't seem to do anything.
I was able to run the docker service when I added subuid and subgid ranges to `sddm`/`gdm-greeter`, respectively. I am not sure about the validity of the solution though. ~~It used to work on stable, so I'm unsure why it stopped.~~

Update 2: It works on stable. Continuing to bisect.
