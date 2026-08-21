From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 00:44:19 +0000
Message-ID: <544393.rc3826443904@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3820800655@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3820800655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3826443904
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,181 @@
> [...]
> +        in {option}`users.users`. Lingering is enabled automatically so the
> +        server can run without an active login session.
> +      '';
> +    };
> +
> +    settings = lib.mkOption {
> +      type = tomlFormat.type;
> +      default = { };

if the config path doesn't exist moonshine will create a default toml and save it (via Config::load_or_create).

```toml
name = "Moonshine"
address = "0.0.0.0"
inhibit_sleep = true

[webserver]
port = 47989
port_https = 47984
enable_pairing = true
certificate = "$HOME/.config/moonshine/cert.pem"
private_key = "$HOME/.config/moonshine/key.pem"

[stream]
port = 48010
timeout = 60

[stream.video]
port = 47998
fec_percentage = 20
encrypt = false
log_frame_spikes = false

[stream.audio]
port = 48000

[stream.control]
port = 47999

[stream.control.gamepad.home_button]
hold_ms = 0
rumble_duration_ms = 50
rumble_intensity = 0.5
suppress_home = false

[compositor]
hdr = true

[compositor.keyboard]
layout = "us"
variant = ""
model = ""
options = ""

[[application]]
title = "Steam"
command = ["/usr/bin/steam", "steam://open/bigpicture"]
pre_command = []
post_command = []
launch_timeout_secs = 2

[[application_scanner]]
type = "steam"
library = "$HOME/.local/share/Steam"
command = ["/usr/bin/steam", "-bigpicture", "steam://rungameid/{game_id}"]
pre_command = []
post_command = []
launch_timeout_secs = 2
```
