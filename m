From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: systemd service sandboxing configuration
Date: Mon, 30 Mar 2026 14:07:59 +0000
Message-ID: <499861.c4155336962@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861#issuecomment-4155336962
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good: I have tried running my node with this and I don't see any issue. I think we can even try to do better, for example:

- we can set `UMask` to limit permissions to `monero:monero`
- `RemoveIPC`, `MemoryDenyWriteExecute`, as I think monerod uses neither of those
- `RestrictAddressFamilies`, monerod uses only plain TCP sockets
- `CapabilityBoundingSet=""`, as we don't need any capability
- *maybe*, `SystemCallFilter=@system-service`
