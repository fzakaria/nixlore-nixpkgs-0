From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Mon, 23 Mar 2026 21:24:35 +0000
Message-ID: <501979.c4113799910@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4113799910
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree this isn't exactly a great solution, but I don't think there's any other option here.

Latest `cosmic-settings-daemon` update was merged a month ago and built fine: https://github.com/NixOS/nixpkgs/commit/e0e2946b5372d187ad3d60acfc5e5ddebead212c

Only started failing once the new vendor code was merged in from staging.

The old vendor code chose `0fa672f8` as the winning rev:

```bash
> git checkout e0e2946b5372d187ad3d60acfc5e5ddebead212c
> nix build .#cosmic-settings-daemon
...
cosmic-settings-daemon>    Compiling cosmic-settings-daemon v0.1.0 (https://github.com/pop-os/dbus-settings-bindings#0fa672f8)
cosmic-settings-daemon>    Compiling cosmic-dbus-a11y v0.1.0 (https://github.com/pop-os/dbus-settings-bindings#0fa672f8)

```
