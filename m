From: "DavidvtWout" <DavidvtWout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add esphome-device-builder
Date: Tue, 07 Jul 2026 14:24:29 +0000
Message-ID: <538707.c4904868899@nixpkgs.nixlore.dev>
In-Reply-To: <538707@nixpkgs.nixlore.dev>
References: <538707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538707#issuecomment-4904868899
X-GitHub-Login: DavidvtWout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package and module have been tested and are working on x86_64-linux.

One limitation I encountered is that esphome is currently only packaged as an application in nixpkgs, not as a Python library. The device-builder depends on it both as a Python import and by calling the binary in a subprocess (for firmware compilation), so I had to use `python3Packages.toPythonModule esphome` as a workaround.
  
This means the esphome Python import and the esphome binary could have a version mismatch. However, the device-builder appears to only import esphome for things like configuration paths and data directory locations, so I don't think a version mismatch would cause any trouble.
