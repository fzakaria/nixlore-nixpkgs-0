From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sun, 29 Mar 2026 15:47:26 +0000
Message-ID: <502944.c4150411275@nixpkgs.nixlore.dev>
In-Reply-To: <502944@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#issuecomment-4150411275
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for investigating the merge behavior.

I also tested this on two of my own systems and the config file in `/var/lib/ipfs/config` did not change before and after this PR.

I don't think that this change requires release notes since there should be no user-visible change (apart from not using IFD).

>  Which also means that before and after this commit there's no way to "unset" values other than overwriting them with null or something.

Is this actually a problem in practice? Unless you can point me at an example where this is actually annoying in practice, I think how this currently works is fine. Maybe changing something in `Datastore.Spec.mounts`? But I think almost nobody will want to change that.

One way to implement this while keeping the configuration stateless (apart from `Identity` and `Pinning`) might be to store the default config as a file in Nixpkgs and then generate NixOS module system options from that. This way, it would be possible to merge lists or overwrite them with `lib.mkForce`. But I currently don't really see a good reason to do that especially considering that this sounds like a lot of work to maintain in the long term.

What would be nice to have would be the ability to apply a specific Kubo settings profile or better multiple profiles one after another. I imagine this to work in the following way:
- Add an option using the NixOS module system. The option is a list and specifies the profiles to apply one after the other.
- Pass the profiles to `ipfs init --empty-repo --profile=` by separating them with a comma as documented by `ipfs init --help`

But this is work for another PR, so let's merge this one.
