From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 00:36:30 +0000
Message-ID: <552103.c7536043867@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7536043867
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a fresh enterprise installation with no pre-existing DB, provisioning fails:
> 
> ```
> Plan: 4 updates, 6 reconciles (17 objects)
> ✓ Updated Enterprise (1 object)
> ✓ Updated Http (1 object)
> ✓ Updated MtaSts (1 object)
> ✗ Reconcile DnsServer failed: jmap error: invalidResultReference: Invalid reference to non-existing object "tenant-mgmt-domain.test" from "dns-hetzner-mgmt-domain.test"
> Done: 3 updated, 1 failed
> error: jmap error: invalidResultReference: Invalid reference to non-existing object "tenant-mgmt-domain.test" from "dns-hetzner-mgmt-domain.test"
> ```
> 
> [...]
> 
> Would this require an `upsert` for `Tenant` first? You mentioned in an earlier comment wanting to rework the plan ordering, based on the schema's per-object references. Would this issue be covered by this as well?

uhhhhhh this looks to me like that is not the plan stalwart-cli is trying to apply..? it seems to be reconciling the `DnsServer` before `Tenant` despite the NDJSON you sent showing `Tenant` first

unless this is an issue with stalwart-cli itself.....?

i already reworked plan ordering based on the schema itself (yea the diff is kinda hard to read given that it also involved a rebase, in the future i will refrain from rebasing and making changes in the same push), so it *should* be fine
