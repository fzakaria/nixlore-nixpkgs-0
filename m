From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 19:24:52 +0000
Message-ID: <500173.c4063723933@nixpkgs.nixlore.dev>
In-Reply-To: <500173@nixpkgs.nixlore.dev>
References: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173#issuecomment-4063723933
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to test, try changing line 1825 of nixos/modules/tasks/network-interfaces.nix like this
```diff
---    systemd.network.links = pipe interfaces [
+++    boot.initrd.systemd.network.links = pipe interfaces [
```
(This probably requires the systemd initrd)
