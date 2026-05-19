From: "SMC17" <SMC17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: ExecStartPre hub update fails in hermetic VMs, cascades to permanent EACCES via bouncer-register StateDirectory
Date: Tue, 19 May 2026 16:07:51 +0000
Message-ID: <520206.c4489681910@nixpkgs.nixlore.dev>
In-Reply-To: <520206@nixpkgs.nixlore.dev>
References: <520206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520206#issuecomment-4489681910
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR up at #521985 — adds `services.crowdsec.hub.updateOnStart` (default `true`, preserves existing behaviour) so operators can disable the unconditional `cscli hub update` call in `ExecStartPre` for hermetic / air-gapped / pre-network-online deployments. Minimal-diff fix; 2 hunks; no breaking change. The secondary half of the cascade (DynamicUser + StateDirectory migration on `crowdsec-firewall-bouncer-register`) is a separate concern and out of scope for this PR.
