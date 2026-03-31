From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Tue, 31 Mar 2026 21:56:09 +0000
Message-ID: <502333.c4165827667@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4165827667
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like the thing https://github.com/NixOS/nixpkgs/pull/330574 was supposed to solve.

I've had [a hunch](https://github.com/NixOS/nixpkgs/pull/330574#issuecomment-2254476497) that `KillMode = "control-group"` should be enough - could you try if this helps? Should be as easy as adding:

```
systemd.services.unifi.serviceConfig.KillMode = "control-group";
```

... into your NixOS config.
