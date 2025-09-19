From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: minor fixup
Date: Fri, 19 Sep 2025 19:48:13 +0000
Message-ID: <437262.r3246873249@nixpkgs.nixlore.dev>
In-Reply-To: <437262@nixpkgs.nixlore.dev>
References: <437262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437262#pullrequestreview-3246873249
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `zrawmSwap.memoryPercent` value should not be limited to 100% because this actually works:

> For reference, I have verified (without this PR) that a negative-sized ZRAM (`zrawmSwap.memoryPercent = -250;`) results in the ZRAM being silently disabled and that a ZRAM above 100% size (`zrawmSwap.memoryPercent = 250;`) works correctly as intended by the Kernel. This means a more restrictive `type = lib.types.ints.between 0 100;` declaration should not be used because it reduces Kernel functionality.
>
> -- https://github.com/NixOS/nixpkgs/pull/444426

The non-negative ZRAM size is covered by https://github.com/NixOS/nixpkgs/pull/444426.
