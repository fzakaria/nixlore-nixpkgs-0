From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 07:00:05 +0000
Message-ID: <552103.c7543138605@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7543138605
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hrmrmmmm.. are your `memberTenantId`s set up correctly? afaik you _have_ to reference the tenant on every object inside it

Yes, that was the problem why my 1st and 2nd report didn't match up - had `memberTenantId` of my `DnsServer` objects temporarily commented out while trying to narrow down a few things.

Now the actual result:
```
stalwart-provision.service: Consumed 110ms CPU time over 136ms wall clock time, 6.8M memory peak, 8.9K incoming IP traffic, 3.9K outgoing IP traffic.

root in 🌐 mail-prod-2b27 in ~ took 2s
❯ systemctl stop stalwart && rm -rf /var/lib/stalwart/db && cat $(cat $(systemctl cat stalwart-provision | grep ExecStart | cut -d\= -f2) | grep STALWART_URL | awk '{print $8}') && systemctl start stalwart && s
{"@type":"update","object":"Enterprise","value":{"apiKey":{"@type":"File","filePath":"/run/credentials/stalwart.service/enterprise.apikey"},"licenseKey":{"@type":"File","filePath":"/run/credentials/stalwart.ser
{"@type":"update","object":"Http","value":{"clientIpSource":"xForwardedFor","usePermissiveCors":true}}
{"@type":"update","object":"MtaSts","value":{"mode":"enforce"}}
{"@type":"reconcile","matchOn":["@type","description"],"object":"DnsServer","scope":null,"value":{"dns-hetzner-domain-one.test":{"@type":"Hetzner","description":"Hetzner DNS for zone domain-one.test","memberTenantId":"#tenant-domain-one.test","secret":{"@type":"File","filePath":"/run/credentials/stalwart.service/hetzner-dns-token.domain-one.test"}},"dns-hetzner-mgmt-domain.test":{"@type":"Hetzner","description":"Hetzner DNS for zone mgmt-domain.test","memberTenantId":"#tenant-mgmt-domain.test","secret":{"@type":"File","filePath":"/run/credentials/stalwart.service/hetzner-dns-token.mgmt-domain.test"}}}}
{"@type":"reconcile","matchOn":["name"],"object":"Tenant","scope":null,"value":{"tenant-domain-one.test":{"name":"domain-one.test"},"tenant-mgmt-domain.test":{"name":"mgmt-domain.test"}}}
{"@type":"reconcile","matchOn":["description"],"object":"AcmeProvider","scope":null,"value":{"acme-letsencrypt-domain-one.test":{"challengeType":"Dns01","contact":{"postmaster@mgmt-domain.test":true},"description":"Let's Encrypt Production for domain-one.test","directory":"https://acme-v02.api.letsencrypt.org/directory","memberTenantId":"#tenant-domain-one.test"},"acme-letsencrypt-staging-domain-one.test":{"challengeType":"Dns01","contact":{"postmaster@mgmt-domain.test":true},"description":"Let's Encrypt Staging for domain-one.test","directory":"https://acme-staging-v02.api.letsencrypt.org/directory","memberTenantId":"#tenant-domain-one.test"},"acme-letsencrypt-staging-mgmt-domain.test":{"challengeType":"Dns01","contact":{"postmaster@mgmt-domain.test":true},"description":"Let's Encrypt Staging for mgmt-domain.test","directory":"https://acme-staging-v02.api.letsencrypt.org/directory","memberTenantId":"#tenant-mgmt-domain.test"},"acme-letsencrypt-mgmt-domain.test":{"challengeType":"Dns01","contact":{"postmaster@mgmt-domain.test":true},"description":"Let's Encrypt Production for mgmt-domain.test","directory":"https://acme-v02.api.letsencrypt.org/directory","memberTenantId":"#tenant-mgmt-domain.test"}}}
{"@type":"reconcile","matchOn":["name"],"object":"Domain","scope":null,"value":{"domain-domain-one.test":{"catchAllAddress":"all@domain-one.test","certificateManagement":{"@type":"Automatic","acmeProviderId":"#acme-letsencrypt-staging-domain-one.test"},"dkimManagement":{"@type":"Automatic","deleteAfter":2592000000,"retireAfter":604800000,"rotateAfter":7776000000,"selectorTemplate":"v{version}-{algorithm}-{date-%Y%m%d}"},"dnsManagement":{"@type":"Automatic","dnsServerId":"#dns-hetzner-domain-one.test","publishRecords":{"autoConfig":true,"autoConfigLegacy":true,"autoDiscover":true,"dkim":true,"dmarc":true,"mtaSts":true,"mx":true,"spf":true,"srv":true,"tlsRpt":true,"tlsa":true}},"enable":true,"memberTenantId":"#tenant-domain-one.test","name":"domain-one.test","reportAddressUri":"mailto:postmaster@domain-one.test","subAddressing":{"@type":"Enabled"}},"domain-mgmt-domain.test":{"catchAllAddress":"all@mgmt-domain.test","certificateManagement":{"@type":"Automatic","acmeProviderId":"#acme-letsencrypt-staging-mgmt-domain.test"},"dkimManagement":{"@type":"Automatic","deleteAfter":2592000000,"retireAfter":604800000,"rotateAfter":7776000000,"selectorTemplate":"v{version}-{algorithm}-{date-%Y%m%d}"},"dnsManagement":{"@type":"Automatic","dnsServerId":"#dns-hetzner-mgmt-domain.test","publishRecords":{"autoConfig":true,"autoConfigLegacy":true,"autoDiscover":true,"dkim":true,"dmarc":true,"mtaSts":true,"mx":true,"spf":true,"srv":true,"tlsRpt":true,"tlsa":true}},"enable":true,"memberTenantId":"#tenant-mgmt-domain.test","name":"mgmt-domain.test","reportAddressUri":"mailto:postmaster@mgmt-domain.test","subAddressing":{"@type":"Enabled"}}}}
{"@type":"update","object":"SystemSettings","value":{"defaultDomainId":"#domain-mgmt-domain.test","defaultHostname":"mail.mgmt-domain.test"}}
{"@type":"reconcile","matchOn":["domainId","name"],"object":"Account","scope":null,"value":{"user-info@mgmt-domain.test":{"@type":"User","credentials":{},"description":"Admin","domainId":"#domain-mgmt-domain.test","memberTenantId":"#tenant-mgmt-domain.test","name":"info","roles":{"@type":"Admin"}},"user-mail@domain-one.test":{"@type":"User","description":"John Doe","domainId":"#domain-domain-one.test","locale":"de-DE","memberTenantId":"#tenant-domain-one.test","name":"mail","timeZone":"Europe/Berlin"}}}
{"@type":"reconcile","matchOn":["name"],"object":"NetworkListener","scope":null,"value":{"listener-imap":{"bind":{"[::]:993":true},"implicitTls":true,"name":"imap","protocol":"imap"},"listener-mgmt":{"bind":{"[::1]:8080":true},"implicitTls":false,"name":"http","protocol":"http"},"listener-sieve":{"bind":{"[::]:4190":true},"implicitTls":true,"name":"sieve","protocol":"manageSieve"},"listener-smtp-relay":{"bind":{"[::]:25":true},"implicitTls":false,"name":"relay","protocol":"smtp"},"listener-smtp-submissions":{"bind":{"[::]:465":true},"implicitTls":true,"name":"submissions","protocol":"smtp"}}}
Job for stalwart-provision.service failed because the control process exited with error code.
See "systemctl status stalwart-provision.service" and "journalctl -xeu stalwart-provision.service" for details.
Starting Stalwart Configuration Provisioning...
connection to http://[::1]:8080 succeeded, attempting to provision onto it
Plan: 4 updates, 6 reconciles (17 objects)
✓ Updated Enterprise (1 object)
✓ Updated Http (1 object)
✓ Updated MtaSts (1 object)
✗ Reconcile DnsServer failed: jmap error: invalidResultReference: Invalid reference to non-existing object "tenant-domain-one.test" from "dns-hetzner-domain-one.test"
Done: 3 updated, 1 failed
error: jmap error: invalidResultReference: Invalid reference to non-existing object "tenant-domain-one.test" from "dns-hetzner-domain-one.test"
stalwart-provision.service: Main process exited, code=exited, status=1/FAILURE
stalwart-provision.service: Failed with result 'exit-code'.
Failed to start Stalwart Configuration Provisioning.
stalwart-provision.service: Consumed 79ms CPU time over 109ms wall clock time, 6.8M memory peak, 8.9K incoming IP traffic, 3.9K outgoing IP traffic.
```

…and there we have it again in the plan: a `reconcile` on `Tenant` (but no `update`/`upsert`) only after various objects refererencing `memberTenantId`.
