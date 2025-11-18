From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: 1.4.1 -> 1.4.3
Date: Tue, 18 Nov 2025 00:10:35 +0000
Message-ID: <456021.c3544411432@nixpkgs.nixlore.dev>
In-Reply-To: <456021@nixpkgs.nixlore.dev>
References: <456021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456021#issuecomment-3544411432
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda thanks for the follow up. I was able to successfully connect to the Seeed Indicator v2.7.14 via serial USB: `contact --port /dev/ttyUSB0` after enabling `USB serial` after a recent reset and flash of the device for both this PR (1.4.3) and unstable (1.4.1).

For anyone curious on the steps (youre setup might vary depending on device):

I had some time to debug this further and it ended up being a misconfiguration in my meshtastic device. It did not have `serial enabled`. So to enable this after installing/upgrading meshtatic on my device  (seeed indicator) I have to navigate to `Settings -> Reboot/Shutdown -> Bluetooth` Which puts me into bluetooth mode for programming (bluetooth pin at the bottom of the screen). I used my the meshtatic phone app to pair to it via bluetooth and set: `Serial -> Enabled` Then press and hold the bluetooth logo on the screen (obviously) to reboot the device out of programming mode. Then connect to it via `/dev/ttyUSB0` from my computer and this PR's version of `contact`.
