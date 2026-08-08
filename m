From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS (master)
Date: Sat, 08 Aug 2026 15:36:19 +0000
Message-ID: <550512.c5226801048@nixpkgs.nixlore.dev>
In-Reply-To: <550512@nixpkgs.nixlore.dev>
References: <550512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550512#issuecomment-5226801048
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're going to run master, at least have the decency to bisect your issues when they arise.

Usually I can catch commit with the actual problem very quickly but this time I was away for 3 days from my second display with this script running :(
```
while true
do
date
nix flake update && nixos-rebuild -v -j 32 --keep-going --keep-failed build --flake .#a7 && nix profile diff-closures --profile /nix/var/nix/profiles/system && nvd diff /run/current-system ./result
date
df -i / && df -h /
sleep 600
done
```
