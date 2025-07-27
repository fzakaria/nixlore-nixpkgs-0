From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 22:34:07 +0000
Message-ID: <428930.c3124765689@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124765689
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try extracting `key.pem` with mode `600` instead of `400`.

IIRC `key.pem` should have permission `600`. As described in https://github.com/NixOS/nixpkgs/pull/408664

Also I don't think you need to manually set the path in `sops.secrets.<key>.path` since setting `services.syncthing.[cert | key]` should do that for you, but it probably doesn't matter.
