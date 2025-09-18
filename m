From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 25.05] teleport_18: init at 18.1.1; teleport_16: 16.5.13 -> 16.5.15; teleport_17: 17.5.4 -> 17.7.3; teleport_18: 18.1.1 -> 18.2.0
Date: Thu, 18 Sep 2025 08:29:57 +0000
Message-ID: <441311.c3306186720@nixpkgs.nixlore.dev>
In-Reply-To: <441311@nixpkgs.nixlore.dev>
References: <441311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441311#issuecomment-3306186720
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport broke the ability to override `withRdpClient` through the `teleport` arg. Not sure what our policy is on breaking the `callPackage` override API in stable channels.

If anyone else runs into this, here's a workaround:

```
teleport_16.override { buildTeleport = args: buildTeleport (args // { withRdpClient = false; })
```
