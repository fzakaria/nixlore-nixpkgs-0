From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Fri, 26 Jun 2026 00:57:29 +0000
Message-ID: <530286.c4805492855@nixpkgs.nixlore.dev>
In-Reply-To: <530286@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#issuecomment-4805492855
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this draft PR on NixOS 26.05 on a Hetzner VM where I consistently saw 

```
dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.device: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.device/start timed out. 
Timed out waiting for device /dev/mapper/dev-disk-byx2dpartuuid-e2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97. 
Dependency failed for /dev/mapper/dev-disk-byx2dpartuuid-e2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97. 
Dependency failed for Swaps. 
swap.target: Job swap.target/start failed with result 'dependency'. 
dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.swap: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.swap/start failed with result 'dependency'. 
dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.device: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2de2259c92x2da77cx2d45fdx2d94e2x2de48b4bc4bc97.device/start failed with result 'timeout'.
```

and it resolved the issue.
