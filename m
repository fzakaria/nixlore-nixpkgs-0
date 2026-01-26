From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatasmart: split dev, bin & doc outputs
Date: Mon, 26 Jan 2026 10:19:49 +0000
Message-ID: <482660.c3798845039@nixpkgs.nixlore.dev>
In-Reply-To: <482660@nixpkgs.nixlore.dev>
References: <482660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482660#issuecomment-3798845039
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Direct dependencies of `libatasmart` build well:

```sh
nix build -Lf. collectd libblockdev thinkfan mate.mate-sensors-applet
```

The `udisks` package uses it for its binaries, and uses `lib.makeBinPath` so it should be fine.
