From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 10 Dec 2026 16:51:47 +0000
Message-ID: <552103.c7593548698@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7593548698
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...]
> ```
> [...]
> {"@type":"reconcile","matchOn":["@type","description"],"object":"DnsServer","scope":null,"value":{"dns-hetzner-domain-one.test":{"@type":"Hetzner","description":"Hetzner DNS for zone domain-one.test","memberTenantId":"#tenant-domain-one.test","secret":{"@type":"File","filePath":"/run/credentials/stalwart.service/hetzner-dns-token.domain-one.test"}},"dns-hetzner-mgmt-domain.test":{"@type":"Hetzner","description":"Hetzner DNS for zone mgmt-domain.test","memberTenantId":"#tenant-mgmt-domain.test","secret":{"@type":"File","filePath":"/run/credentials/stalwart.service/hetzner-dns-token.mgmt-domain.test"}}}}
> {"@type":"reconcile","matchOn":["name"],"object":"Tenant","scope":null,"value":{"tenant-domain-one.test":{"name":"domain-one.test"},"tenant-mgmt-domain.test":{"name":"mgmt-domain.test"}}}
> [...]
> ✗ Reconcile DnsServer failed: jmap error: invalidResultReference: Invalid reference to non-existing object "tenant-domain-one.test" from "dns-hetzner-domain-one.test"
> [...]
> ```
> 
> …and there we have it again in the plan: a `reconcile` on `Tenant` (but no `update`/`upsert`) only after various objects refererencing `memberTenantId`.

sounds like the sorting is not taking memberTenantId into account. mmm.. i will do some testing

and just to double check, you've got `services.stalwart.provision.enterprise = true;`?
