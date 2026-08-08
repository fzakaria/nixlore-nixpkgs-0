From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: init at 0.20.0
Date: Sat, 08 Aug 2026 12:44:13 +0000
Message-ID: <550463.c5226156711@nixpkgs.nixlore.dev>
In-Reply-To: <550463@nixpkgs.nixlore.dev>
References: <550463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550463#issuecomment-5226156711
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use this module I had to define the following in my NixOS configuration:

```nix

systemd.services."home-assistant".serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;

```

This issue originates in pyopenssl, so I assume there has been some prior art to this. Still this feels less than optimal. Not sure if we can do much here :/
