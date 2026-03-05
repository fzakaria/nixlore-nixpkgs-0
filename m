From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Thu, 05 Mar 2026 02:03:28 +0000
Message-ID: <495303.c4001594804@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4001594804
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh, I think basing this on how secrets are currently handled by NixOS/sops-nix/agenix is a significant limitation, though I understand why you do.

But to make my case, the current mechanism is *already* inadequate for more sophisticated use cases. Most services that use `DynamicUser` cannot handle secrets; you have to explicitly do indirection by manually setting `serviceConfig.LoadCredential` and then hard-coding a path to `/run/credentials`, or neuter the usefulness of `DynamicUser` by making a static user/group after all (as many services do, presumably because people don't know about `LoadCredential`).

Any sane implementation using `LoadCredential` on the other hand would also inherently break the contract as written, because the secrets will only exist at service runtime, not immediately after deployment.

I also don't see too clearly how this would integrate with services like e.g. vault, or more complex things like secrets that are encrypted-at-rest, while integrating cleanly with more granular service management than the activation script.

It'd be nice to see at least a sketch of how more sophisticated secrets management than shoving around files would be implemented. It's probably *possible* to adhere to this contract, but I think it would be limiting and encourage bad practices (like what we do today with creating secrets in multiple locations just so that systemd-creds can read them from somewhere).

In my eyes, ideally a secrets management contract for NixOS wouldn't worry about file ownership as a first-class citizen. That seems like a detail of methods of storing secrets, rather than communicating how secrets should be found and accessed *in general*.

I don't mean to make the perfect the enemy of the good, but I feel like this is the type of thing that will be hard to change, and I already see issues. We'd probably do better by looking at the schemas for things like systemd-creds or vault and coming up with a way to implement local-file based secrets using those schemas, rather than the other way around. That'd likely also result in a nicer interface for secrets generation.

I think it'd be *very* nice if contracts could help finally get secrets management to be a first-class concept in the NixOS world, but that probably takes a bit more design work. So I agree with @KiaraGrouwstra that this might not be the best use case to choose for a first attempt.
