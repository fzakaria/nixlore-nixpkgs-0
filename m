From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Mon, 02 Feb 2026 10:54:05 +0000
Message-ID: <484382.c3834399094@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3834399094
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I have a solution. 

It turns out the patch works regardless of which user the daemon is running as. The only thing that depends on the user is the dbus auto-start mechanism, however wpa_supplicant is a systemd service, so the `User=` property is actually ignored.

So, I left `User=root` in the dbus service file, and just updated the dbus policy to allow either `root` or `wpa_supplicant` to own the interface.

I tested all `nixosTests.wpa_supplicant` and `nixosTests.networking.networkmanager` with or without `enableHardening` and everything looks ok. I also added a subtest for the dbus autostarting.
