From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: fix inverted tun.device length assertion
Date: Mon, 21 Sep 2026 22:24:18 +0000
Message-ID: <565501.rc4066924065@nixpkgs.nixlore.dev>
In-Reply-To: <565501.patch.a2fbe4fa45b0@nixpkgs.nixlore.dev>
References: <565501@nixpkgs.nixlore.dev> <565501.patch.a2fbe4fa45b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565501#discussion_r4066924065
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix

We may want to additionally say

```
// optionalAttrs (!netCfg.tun.disable) {
  dev = netCfg.tun.device;
}
```
