From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 08:36:09 +0000
Message-ID: <552103.c7273109248@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7273109248
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp

> Just stumbled upon an issue of which I'm not sure, whether/how to address this within the scope of this PR:
> 
> [...]
> 
> So it cannot delete the `Directory` objects, since they're still referenced by the `Domain` objects.
> 
> As far as I understand, the `ndjson` plan is applied in an imperative way, so it isn't first fully consumed, processed and such dependencies are resolved internally, but it's the plan's job to be ordered in a way which allows for it to execute.
> 
> But then again, looking at the `ndjson`, I see the `reconcile` for `Domain` ordered before the `reconcilce` for `Directory`.
> 
> Is this a downstream (to be addressed here) or upstream (to be addressed as Stalwart issue) problem?

interesting problem! i believe this is caused by the fact that the reconcile cleanup pass works in reverse order:

> **Reconcile cleanup pass, in reverse order.** During the apply pass, each reconcile marked for deletion the existing objects that the plan did not match. Those objects are destroyed now, with the reconciles processed from the last to the first. The deletes wait until the whole apply pass has finished, and they then run children first. By the time an object is deleted, any dependent has therefore already been repointed or removed, so a leftover child does not block the deletion of a leftover parent. A plan with no reconcile operations skips this pass.

as such, this is an issue to solve here. because your reconcile of the Directory objects has no members (and thus, no domains are referencing them), the provision-check-sort script sees them as having no relation and sorts them arbitrarily (so in this case, in the wrong order)

this would suggest that instead of ordering plans based on a topo-sort of the object references between their values, they should be ordered based on a topo-sort of the *possible* references that could exist, so *always* sorting a Directory operation before a Domain operation, because we don't know if there are domains referencing directories that would fail to be cleaned up

i will look at this further and modify the sorting script. i suspect this will end up as part of the schema reading phase of the script, where any fields that reference other objects will have dependencies added there, then order objects based on that order instead of building one from the fields referenced in the plan
