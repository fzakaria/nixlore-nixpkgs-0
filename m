From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2026.5.3 -> 2026.6.2
Date: Thu, 25 Jun 2026 12:18:57 +0000
Message-ID: <534724.c4799121754@nixpkgs.nixlore.dev>
In-Reply-To: <534724@nixpkgs.nixlore.dev>
References: <534724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534724#issuecomment-4799121754
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @SuperSandro2000 I've looked into packaging the dashboard, and while it most likely went fine, I came across a roadbump:
With the legacy dashboard, the ESPHome package required the `esphome-dashboard` Python package. With the new device builder, it's the other way around, the [device builder requires the `esphome` Python package (as an optional dependency for some reason)](https://github.com/esphome/device-builder/blob/2e377b7756c161779f28016c014de23d8e80bff5/pyproject.toml#L56-L58).
In Nixpkgs, we currently have ESPHome set up using `buildPythonApplication`. My intuition would be to move the main package to the main package to `pkgs/development/python-modules`, use `toPythonApplication` on it and have the device builder as a separate package. I'd be happy about some feedback before I go ahead moving packages around though. Please let me know if you have any thoughts on this.

Update: See #535285.
