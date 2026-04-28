From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Tue, 28 Apr 2026 20:54:08 +0000
Message-ID: <506168.c4338982183@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#issuecomment-4338982183
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out that there where several problems caused by my setup and the hardware.

- WirePlumber was fighting bluetooth=off, automatically turning on Bluetooth trying to auto-connect trusted devices. This is solved by an `rfkill block` and systemd-rfkill's automatic restoration.
- My Lenovo X1 Yoga turns on Bluetooth via `thinkpad_acpi` every time the system boots. This is solved by recording the Bluetooth  state in `/var/lib/bluetooth/power-state` and re-applying it after the ACPI call.
