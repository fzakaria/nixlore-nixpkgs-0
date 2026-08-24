From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 24 Aug 2026 21:36:45 +0000
Message-ID: <517382.c5401684785@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-5401684785
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Yes. I reproduced the original `nixos-raspberrypi` case. I removed the old `postConfigure` `sed` workaround, set `LOCALVERSION = lib.kernel.freeform ""`, and built the full `linux_rpi3` kernel.

The generated config contains `CONFIG_LOCALVERSION=""` and the image reports `Linux version 6.12.87`.
