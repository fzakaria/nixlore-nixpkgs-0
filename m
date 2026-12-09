From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 05:54:07 +0000
Message-ID: <552103.c7541876564@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7541876564
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uhhhhhh this looks to me like that is not the plan stalwart-cli is trying to apply..? it seems to be reconciling the `DnsServer` before `Tenant` despite the NDJSON you sent showing `Tenant` first

To ensure this matches, I did it all in one go:
```bash
systemctl stop stalwart && \
  rm -rf /var/lib/stalwart/db && \
  cat $(cat $(systemctl cat stalwart-provision | grep ExecStart | cut -d\= -f2) | grep STALWART_URL | awk '{print $8}') && \
  systemctl start stalwart && \
  systemctl start stalwart-provision ; \
  journalctl -n20 -e -u stalwart-provision -o cat
```

The result:
```
root in 🌐 mail-prod-2b27 in ~ took 4s
❯ systemctl stop stalwart && rm -rf /var/lib/stalwart/db && cat $(cat $(systemctl cat stalwart-provision | grep ExecStart | cut -d\= -f2) | grep STALWART_URL | awk '{print $8}') && systemctl start stalwart && s
{"@type":"update","object":"Enterprise","value":{"apiKey":{"@type":"File","filePath":"/run/credentials/stalwart.service/enterprise.apikey"},"licenseKey":{"@type":"File","filePath":"/run/credentials/stalwart.ser
{"@type":"update","object":"Http","value":{"clientIpSource":"xForwardedFor","usePermissiveCors":true}}
{"@type":"update","object":"MtaSts","value":{"mode":"enforce"}}
{"@type":"reconcile","matchOn":["name"],"object":"Tenant","scope":null,"value":{"tenant-domain-one.test":{"name":"domain-one.test"},"tenant-mgmt-domain.test":{"name":"mgmt-domain.test"}}}
{"@type":"reconcile","matchOn":["description"],"object":"AcmeProvider","scope":null,"value":{"acme-letsencrypt-domain-one.test":{"challengeType":"Dns01","contact":{"postmaster@mgmt-domain.test":true},"description":"Let's
{"@type":"reconcile","matchOn":["@type","description"],"object":"DnsServer","scope":null,"value":{"dns-hetzner-domain-one.test":{"@type":"Hetzner","description":"Hetzner DNS for zone domain-one.test","secret":{"@
{"@type":"reconcile","matchOn":["name"],"object":"Domain","scope":null,"value":{"domain-domain-one.test":{"catchAllAddress":"all@domain-one.test","certificateManagement":{"@type":"Automatic","acmeProviderId":"#ac
{"@type":"update","object":"SystemSettings","value":{"defaultDomainId":"#domain-mgmt-domain.test","defaultHostname":"mail.mgmt-domain.test"}}
{"@type":"reconcile","matchOn":["domainId","name"],"object":"Account","scope":null,"value":{"user-info@mgmt-domain.test":{"@type":"User","credentials":{},"description":"Admin","domainId":"#domain-mgmt-domain.test","memberTenantI
{"@type":"reconcile","matchOn":["name"],"object":"NetworkListener","scope":null,"value":{"listener-imap":{"bind":{"[::]:993":true},"implicitTls":true,"name":"imap","protocol":"imap"},"listener-mgmt":{"bind":{"[
Job for stalwart-provision.service failed because the control process exited with error code.
See "systemctl status stalwart-provision.service" and "journalctl -xeu stalwart-provision.service" for details.
~
~
Starting Stalwart Configuration Provisioning...
connection to http://[::1]:8080 succeeded, attempting to provision onto it
Plan: 4 updates, 6 reconciles (17 objects)
✓ Updated Enterprise (1 object)
✓ Updated Http (1 object)
✓ Updated MtaSts (1 object)
✓ Reconciled Tenant (2 objects)
✓ Reconciled AcmeProvider (4 objects)
✓ Reconciled DnsServer (2 objects)
✗ Reconcile Domain failed: Domain: create failed for `domain-domain-one.test` (operation #7): Invalid reference (invalidForeignKey)
    DnsServer with id jsn9012tleaa is not assigned to the same tenant as this object.
    Object:     DnsServer jsn9012tleaa (plan reference #dns-hetzner-domain-one.test)
Done: 3 updated, 8 created, 1 failed
error: Domain: create failed for `domain-domain-one.test` (operation #7): Invalid reference (invalidForeignKey)
    DnsServer with id jsn9012tleaa is not assigned to the same tenant as this object.
    Object:     DnsServer jsn9012tleaa (plan reference #dns-hetzner-domain-one.test)
stalwart-provision.service: Main process exited, code=exited, status=1/FAILURE
stalwart-provision.service: Failed with result 'exit-code'.
Failed to start Stalwart Configuration Provisioning.
stalwart-provision.service: Consumed 74ms CPU time over 3.488s wall clock time, 6.6M memory peak, 13.2K incoming IP traffic, 9.2K outgoing IP traffic.
```

EDIT: Just realized - you're right, there's something off. This is a different issue. Investigating this now.
