From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matter-server: bluetooth commissioning not working due to dbus access issues
Date: Mon, 23 Mar 2026 17:39:42 +0000
Message-ID: <502703.c4112498657@nixpkgs.nixlore.dev>
In-Reply-To: <502703@nixpkgs.nixlore.dev>
References: <502703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502703#issuecomment-4112498657
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that module attempts to expose dbus already https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/home-automation/matter-server.nix#L99 but runtime access checks reject it

Extra debug option is entering unit environment with `sudo systemd-analyze unit-shell matter-server` - this will be running as root and you could launch a 2nd instance of matter-server in this environment (on a different port, because you can't enter unit shell of not running unit), and it will have access to dbus and be able to provision (note that this manual setup will be creating `/var/lib/matter-server/*.json` files owned by root)
