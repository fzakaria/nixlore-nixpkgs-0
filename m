From: "mathkimchi" <mathkimchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad acting as mouse after suspend
Date: Sat, 22 Aug 2026 04:56:13 +0000
Message-ID: <551770.c5378008762@nixpkgs.nixlore.dev>
In-Reply-To: <551770@nixpkgs.nixlore.dev>
References: <551770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551770#issuecomment-5378008762
X-GitHub-Login: mathkimchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running:

```sh
sudo modprobe -r i2c_hid_acpi i2c_hid
sudo modprobe i2c_hid_acpi i2c_hid
```

manually makes gestures work again, but putting that inside `powerManagement.resumeCommands` doesn't work, even with a sleep. I think whatever is causing the touchpad to stop working is set to always run after the `powerManagement.resumeCommands` is run.
