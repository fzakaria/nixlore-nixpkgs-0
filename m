From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2026.3.3 -> 2026.4.0
Date: Sun, 26 Apr 2026 10:38:01 +0000
Message-ID: <510390.c4321834986@nixpkgs.nixlore.dev>
In-Reply-To: <510390@nixpkgs.nixlore.dev>
References: <510390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510390#issuecomment-4321834986
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems in https://github.com/esphome/esphome/pull/15666 a new entrypoint for platformio was introduced (https://github.com/esphome/esphome/blob/dev/esphome/platformio_runner.py), which then tries to `import platformio`. That doesn't work with the nix packaged `platformio-chrootenv`, and previously EPSHome just called the platformio binaries, not trying to import it.

I guess we need some kind of patch similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/es/esphome/esp32-post-build-esptool-reference.patch which restores the pre 2026.4 behavior and calls the pio binary directly.
