From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.arpscan_tracker: 2.2.2 -> 2.3.0
Date: Mon, 30 Nov 2026 14:20:45 +0000
Message-ID: <590205.c7281225947@nixpkgs.nixlore.dev>
In-Reply-To: <590205@nixpkgs.nixlore.dev>
References: <590205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590205#issuecomment-7281225947
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and ran the upstream suite for this bump.

**Build** (`x86_64-linux`): green; the hash matches the `2.3.0` tag tarball, the manifest check passes, and the installed manifest reports `2.3.0` with `["scapy>=2.8.0", "ouilookup>=0.3.1"]`.

**Requirements are already satisfied**: nixpkgs carries `scapy 2.8.0` (2.3.0 raises the floor from "any" to `>=2.8.0`) and `ouilookup 0.3.1`, so no dependency changes are needed. `hacs.json` still promises HA `2026.3.0`, well below what nixpkgs ships.

**Upstream tests**: 110 passed (`pytest-homeassistant==2026.11.3`, `scapy 2.8.0`, `ouilookup 0.3.1`, HA 2026.11.3).

Behaviour changes in this release, for reviewers: two new *Options*-flow settings, both off by default — "Remove Devices Not Seen For (days)" and "Ignore Private MAC Addresses". Also note 2.2.3, which this update skips over, stopped refreshing the `last_seen` attribute of devices that are home (a template reading it on a present device now gets nothing).

Separately: the package doesn't run those 110 tests because they need `pytest-homeassistant` (the harness upstream moved to), which nixpkgs doesn't carry. Not a blocker for this PR, but it would be a worthwhile follow-up once that harness exists.
