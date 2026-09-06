From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Sun, 06 Sep 2026 21:13:07 +0000
Message-ID: <559923.c5562211331@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#issuecomment-5562211331
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nom build --impure --expr '(import ./. { }).dnsvizor.override { target = "hvt"; }'
$ nix shell nixpkgs#solo5 -c solo5-elftool query-abi ./result/share/mirageos/dnsvizor.hvt
{
  "type": "solo5.abi",
  "target": "hvt",
  "version": 2
}

$ nom build --impure --expr '(import ./. { }).dnsvizor.override { target = "spt"; }'
$ nix shell nixpkgs#solo5 -c solo5-elftool query-abi ./result/share/mirageos/dnsvizor.spt
{
  "type": "solo5.abi",
  "target": "spt",
  "version": 2
}

$ nom build --impure --expr '(import ./. { }).dnsvizor.override { target = "virtio"; }'
$ nix shell nixpkgs#solo5 -c solo5-elftool query-abi ./result/share/mirageos/dnsvizor.virtio
{
  "type": "solo5.abi",
  "target": "virtio",
  "version": 1
}

$ nom build --impure --expr '(import ./. { }).dnsvizor.override { target = "muen"; }'
$ nix shell nixpkgs#solo5 -c solo5-elftool query-abi ./result/share/mirageos/dnsvizor.muen
{
  "type": "solo5.abi",
  "target": "muen",
  "version": 3
}
```

ggs yall 😭 i think these should be move into install test phase

cc @ju1m @jian-lin @imincik @NixOS/ngi-nixpkgs
