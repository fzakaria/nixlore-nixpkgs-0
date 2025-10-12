From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Sun, 12 Oct 2025 10:46:23 +0000
Message-ID: <449760.c3394151944@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3394151944
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even before, the `result` folder was somehow not created for `-bin` packages.

To test the packages, try:

```bash
nixpkgs-review pr 449760
cd nixpkgs
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o thunderbird-esr-bin -A pkgs.thunderbird-esr-bin
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o thunderbird-latest-bin -A pkgs.thunderbird-latest-bin
```

then, if you are using ESR version:

```bash
thunderbird-esr-bin/bin/thunderbird
thunderbird-latest-bin/bin/thunderbird -P test
```

otherwise (using latest version):

```bash
thunderbird-esr-bin/bin/thunderbird -P test
thunderbird-latest-bin/bin/thunderbird
```
