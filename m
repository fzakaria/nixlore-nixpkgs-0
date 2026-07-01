From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Wed, 01 Jul 2026 11:11:35 +0000
Message-ID: <535285.c4853738285@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4853738285
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karlbeecken As far as I understand, the device builder doesn't really take the same place the dashboard currently has, it is pretty much a standalone application. As a result, it should be sufficient to simply remove the old dashboard completely with the next major release (upstream already removed it in master).

I've updated from 1.0.17 to 1.0.22. Specifically not the newer 1.0.23 that is out already since that version requires zeroconf 0.150.0, which has just been released a week ago. It's not a random version requirement either, they specifically use a function introduced in that version. Looking at zeroconf, apparently updating that has historically been a bit of an annoyance since lots of packages, including the entire Home Assistant ecosystem, depend on it, so I'm not sure how soon we'll be able to ship a newer version.
- https://github.com/esphome/device-builder/releases/tag/1.0.23
- https://github.com/esphome/device-builder/releases/tag/1.0.22
- https://github.com/esphome/device-builder/pull/1770
- https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.150.0

FYI, I've prepared a PR at #537354 that moves esptool to python-modules, and I'll probably create another PR for platformio. That should resolve the interpreter version issues we had.

Finally, would you be interested in being added as a maintainer to the esphome-device-builder @karlbeecken? (anyone else is also welcome, of course)
