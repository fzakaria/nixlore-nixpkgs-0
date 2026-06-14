From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.upnpclient: add nix-update-script
Date: Sun, 14 Jun 2026 23:04:07 +0000
Message-ID: <527131.c4703359179@nixpkgs.nixlore.dev>
In-Reply-To: <527131@nixpkgs.nixlore.dev>
References: <527131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527131#issuecomment-4703359179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That already works

```
 ➜ nix-update python3Packages.upnpclient
$ nix-instantiate --eval --json --strict /nix/store/b07ffs23q7d737fg2mg99agkwz505q21-nix-update-1.15.1/lib/python3.13/site-packages/nix_update/eval.nix --argstr importPath /home/sandro/src/nixpkgs --argstr attribute '["python3Packages", "upnpclient"]' --arg isFlake false --arg sanitizePositions true
fetch https://github.com/flyte/upnpclient/releases.atom
$ git diff --color=never --word-diff=porcelain -- /home/sandro/src/nixpkgs/pkgs/development/python-modules/upnpclient/default.nix
Not updating version, already 2.0.3
Package maintainers:
  - Jonas Eana (@eana)
$ git -C /home/sandro/src/nixpkgs diff -- /home/sandro/src/nixpkgs/pkgs/development/python-modules/upnpclient
No changes detected, skipping remaining steps
```
