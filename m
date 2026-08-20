From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add networkRetries option for network probing
Date: Thu, 20 Aug 2026 14:18:13 +0000
Message-ID: <551578.c5357148193@nixpkgs.nixlore.dev>
In-Reply-To: <551578@nixpkgs.nixlore.dev>
References: <551578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551578#issuecomment-5357148193
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add the system.autoUpgrade.networkRetries option for network probing with exponential backoff

Considering upstream commit [141053fbaebf ("feat(libstore): configurable HTTP retry with full-jitter backoff")](https://github.com/NixOS/nix/commit/141053fbaebf386abc1e31ca4ab74af337c8c4ef) would result in future undesired behavior drifts when re-implementing exponential backoff here, it might instead be better to integrate with upstream's `filetransfer-retry-attempts` and `filetransfer-retry-delay` options. Ideally, these setting should be scoped to this service without affecting the global `nix.conf` behavior. Extending this design ecosystem-wide, enabling new `systemd.services.<name>.nixNetworkRetry.{enable,filetransferRetryDelay,filetransferRetryAttempts}` options would attach network retry logic based on new `systemd.services.nixNetworkRetry.{enable,filetransferRetryDelay,filetransferRetryAttempts}` global settings. However, it would still be great to support network retries for non-Nix resolutions.

I would be happy to work on this once the design reaches a consensus.

The https://github.com/NixOS/nix/issues/15419 discussion might be related.
