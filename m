From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] audit: 4.1.1-unstable-2025-08-01 -> 4.1.2, cleanup
Date: Mon, 15 Sep 2025 08:17:04 +0000
Message-ID: <441506.c3290977949@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506#issuecomment-3290977949
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `Type=simple` is in the process of being deprecated. `Type=exec` might be an option, but imo that consideration should be moved upstream. As it stands, audit writes the pid file unconditionally, even if we do Type=simple: https://github.com/linux-audit/audit-userspace/blob/8ed522ae8ef3313d74b944fadd7d8cc01dc814dd/src/auditd.c#L882
Further, @arianvp suggested switching to `Type=forking` and @ElvishJerricco followed up by suggesting to use the upstream unit (in systemd matrix room).
2. a) yes, and i kept that loading of rules. But `augenrules` *was* broken, so fixing it should be an improvement. And it may still be useful (in different context), happy to split it to a `$scripts` output if necessary (and delete the service we don't use from the package).
2. b) not quite. This PR does not actually make use of the `augenrules`-based `audit-rules` service. In fact we are setting `systemd.services.audit-rules.enable = lib.mkDefault false;` to disable that service.
4. About `augenrules`: `augenrules` as stand-alone script may still be useful. Not in its current form, but once I made it accept path arguments of where to load/put rules, it *may* be an interesting script to call not as part of a service, but as part of a nix file writer to generate/collect rules. Our current rule generation is limited in the fact it can only consume and write strings. This means any *package* providing *rule files* would inherently require IFD to build the complete audit rule set, and i would rather not rely on this inferior pattern.
