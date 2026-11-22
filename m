From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 22 Nov 2026 11:04:45 +0000
Message-ID: <552103.c7078204572@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7078204572
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stumbled upon an issue of which I'm not sure, whether/how to address this within the scope of this PR:

Initially, I configured several OIDC Directories for external auth.
Those are not in use anymore (the service is shutdown currently) for various reasons (clients not implementing [PACC](https://datatracker.ietf.org/doc/draft-ietf-mailmaint-pacc/) and [DCR](https://datatracker.ietf.org/doc/draft-ietf-mailmaint-dcr/) yet, bugs in Authentik, …).

So the plan was:
- update my inputs
- upgrade Stalwart to 1.1.1
- remove the `Directory` objects from my provision configuration
- utilize [the fixed `provision-check-sort.lua`](https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4576303059) to get rid of undefined `Directory` objects

The result is now:
`stalwart.service` is stuck on startup and times out after multiple start attempts, since Stalwart tries to contact each OIDC Directory on startup.

I set `TimeoutStartSec=300` (this could be potentially be determined by setting it to at least `number of directory objects` *  `30`), which allowed for Stalwart to start, only to be presented with the next issue:
```
Starting Stalwart Configuration Provisioning...
connection to http://[::1]:8080 succeeded, attempting to provision onto it
Plan: 4 updates, 7 reconciles (17 objects)
✓ Updated Enterprise (1 object)
✓ Updated Http (1 object)
✓ Updated MtaSts (1 object)
✓ Reconciled DnsServer (3 objects)
✓ Reconciled AcmeProvider (2 objects)
✓ Reconciled Domain (3 objects)
✓ Updated SystemSettings (1 object)
✓ Reconciled Account (4 objects)
✓ Reconciled Directory (0 objects)
✓ Reconciled NetworkListener (4 objects)
✓ Reconciled Tracer (1 object)
✗ Reconcile Directory failed: Directory: destroy failed for id jl02mp27amaa: Object is linked (objectIsLinked)
    Object:     Directory jl02mp27amaa
    Linked by:  Domain d
Done: 21 updated, 1 failed
error: Directory: destroy failed for id jl02mp27amaa: Object is linked (objectIsLinked)
    Object:     Directory jl02mp27amaa
    Linked by:  Domain d
```

So it cannot delete the `Directory` objects, since they're still referenced by the `Domain` objects.

As far as I understand, the `ndjson` plan is applied in an imperative way, so it isn't first fully consumed, processed and such dependencies are resolved internally, but it's the plan's job to be ordered in a way which allows for it to execute.

But then again, looking at the `ndjson`, I see the `reconcile` for `Domain` ordered before the `reconcilce` for `Directory`.

Is this a downstream (to be addressed here) or upstream (to be addressed as Stalwart issue) problem?
