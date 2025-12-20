From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sat, 20 Dec 2025 23:01:08 +0000
Message-ID: <432529.c3678188520@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3678188520
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, i think i can explain what i did now.
rather than having found an actual solution, i instead managed to obtain what seemed like a nicer nextcloud test by taking two shortcuts:

1. given the consumer doesn't directly need to use results from the back-up jobs, it isn't essential for the consumer to know the provider in this case, allowing to drop one side of the dual link in such select scenarios. in my nextcloud test, this had originally gone by unnoticed to me, as i had unwittingly just verified the output from the provider's end (`config.nodes.nextcloud.services.restic.fileBackup.outputs.nextcloud.backupService`), never having bothered making the link as consumers for contracts of this class tend not to need it.
1. i also had not bothered explicitly linking in the test to show the consumer to the provider, in the sense i instead had nextcloud report its request back to the contract (`contracts.fileBackup.requests.nextcloud = config.services.nextcloud.fileBackup.input;`), whereas from the provider's side i opted to just handle any such `fileBackup` requests in batch (`services.restic.fileBackup.enable = true;`).

while that might not amount to a proper solution (and in fact, i hadn't really solidified a new provider structure or contracting flow), it may be of interest to take these tricks into account to use when appropriate.
because putting things together, i think we now know of a few scenarios that could help simplify things, from the perspective of the linking user:

1. output-less contract usage, i.e. not needing to reference output in the consumer (haskell: `m ()`): could allow skipping the link informing the consumer of the provider (-> skip `services.nextcloud.fileBackup.provider = config.services.restic.backups.nextcloud.fileBackup;`). if we can verify this, we should document in `contracts.*.consumer.provider` this is for exposing `output` to the consumer, so people will know when to set it (which may be never, if we ever get a contract with no `output`, always, if the consuming service uses this output, or otherwise, at least when the user (= person who does the linking) want to use `<consumer>.output` themselves). note that from the `consumer` perspective, an output-less contracts could be deemed equivalent (?) to just exposing some data (the `input`) through a structured type (the 'contract'), which could then be used even without going through contracts. this could perhaps be the case then for the existing back-up contracts. (note that, in my implementation, the idea to aggregate such `input`s to handle them in bulk may nevertheless offer some additional convenience over just having a type.)
1. not needing to individually configure requests of a given contract: allows aggregating consumer input in the background so one only needs to pass such aggregate demand to a provider (-> rather than the granular `services.restic.backups.nextcloud.fileBackup.consumer = config.services.nextcloud.fileBackup;`, settle for using global toggles/tweaks as in [my nextcloud test](https://github.com/KiaraGrouwstra/nixpkgs/compare/ff06bd3398fb1bea6c937039ece7e7c8aa396ebf...contracts-split-blocks-module#diff-77a5f0a443a876565db4c619b4b7fa77486f5ada748ae91a4d29f6160e418dc7)). we may wanna check if we can get a nice example for such bulk usage, maybe without straying as much from your implementations as i had.
1. ~~'pure' (effect-less) contract usage, i.e. not needing to write `config` to arbitrary options (as found by [comparing with `module-interfaces`](https://github.com/NixOS/nixpkgs/pull/432529/files#r2328710574)): could allow skipping the link informing the provider of the consumer (i.e. `contracts.*.provider.consumer`, so skipping `services.restic.backups.nextcloud.fileBackup.consumer = config.services.nextcloud.fileBackup;`), given a contract variant using `module-interfaces`-like wiring. now, i'm not sure if we'd have entire contracts for which we could tell this is the case tho, in the sense the desire to set configuration would seem like a provider concern. now,~~ following @ibizaman's intuition, i think if one just needed such a pure function, then function is the right abstraction, i.e. one would not need contracts in the first place.
