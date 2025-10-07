From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: generate resolv.conf when resolved is disabled
Date: Tue, 07 Oct 2025 09:54:13 +0000
Message-ID: <445510.c3376071528@nixpkgs.nixlore.dev>
In-Reply-To: <445510@nixpkgs.nixlore.dev>
References: <445510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445510#issuecomment-3376071528
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is correct. NixOS uses resolvconf by default (unless  environment.etc."resolv.conf" or some service like resolved is used), so static entries should be configured by running `resolvconf -a static`, otherwise they can be overwritten by any program invoking resolvconf. See [network-interfaces-scripted.nix#161](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-scripted.nix#L161)

The networkd backend should probably do the same thing.
