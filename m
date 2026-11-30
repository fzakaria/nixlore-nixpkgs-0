From: "Erithax" <Erithax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 22:30:24 +0000
Message-ID: <552103.c7293936101@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7293936101
X-GitHub-Login: Erithax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm also setting this up on a server. Almost done and no issues so far, except an API key I've created for admin via stalwart-cli keeps disappearing after `nixos-rebuild switch` but I suspect that's user error, learning lots...
> 
> Are you referring to the enterprise API key? If you're using the `provision` module, give this approach a try:

No, just `stalwart-cli create ApiKey [...]`

> > I'm also setting this up on a server. Almost done and no issues so far, except an API key I've created for admin via stalwart-cli keeps disappearing after `nixos-rebuild switch` but I suspect that's user error, learning lots...
> 
> for the fallback admin? i'd recommend provisioning a separate admin user, the fallback admin is rather "special" and shouldn't be relied on to hold any state, just its privileges and password.

No, although my fallback admin's username is also 'admin', when I create the ApiKey via 
```
stalwart-cli create ApiKey --url http://127.0.0.1:8080 --user admin@mydomain.com --field description='Bulwark' --field 'permissions={"@type":"Replace","permissions":{"authenticate":true,"actionUpdateApps":true,"sysActionCreate":true,"sysApplicationGet":true,"sysApplicationCreate":true,"sysApplicationUpdate":true,"sysApplicationDestroy":true,"sysApplicationQuery":true}}' --insecure
```
I then provide the credentials of the 'normal' admin@mydomain.com user, provisioned by
```
          Account = {
            reconcile = false;
            match = [
              "name"
              "domainId"
            ];
            objects = {
              user-info = variant "User" {
                name = "admin";
                domainId = "#main-domain";
                memberGroupIds = [ "#group-admin" ];
                roles = variant "Admin" { };
                credentials = [ (variant "Password" { secret = "xxxxxxxxxxx"; }) ];
              };
              group-admin = variant "Group" {
                name = "admins";
                domainId = "#main-domain";
                description = "Administrators";
                roles = variant "Default" { };
                aliases = [
                  {
                    enable = true;
                    name = "postmaster";
                    domainId = "#main-domain";
                  }
                ];
              };
            };
          };
```
so I assume it's using the right one.

Also, it doesn't just disappear from Stalwart Web UI, it also disappears from
```
stalwart-cli query ApiKey --url http://127.0.0.1:8080 --user admin@mydomain.com --insecure
```
after a `nixos-rebuild switch`. 

Also, other things like some accounts I created in Stalwart Web UI and their emails do not disappear, AFAICT only this API key.

Here is stalwart-provision.service logging:
```
Nov 29 23:31:59 SomeHost systemd[1]: Starting Stalwart Configuration Provisioning...
Nov 29 23:31:59 SomeHost bash[10724]: Plan: 0 destroy, 4 update, 1 create, 2 upsert, 2 reconcile (10 objects)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ updated BlobStore (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ updated Http (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ updated MtaSts (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ upserted Certificate (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ reconciled Domain (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ updated SystemSettings (1)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ upserted Account (2)
Nov 29 23:31:59 SomeHost bash[10724]: ✓ reconciled NetworkListener (5)
Nov 29 23:32:00 SomeHost bash[10724]: ✓ created Action (1)
Nov 29 23:32:00 SomeHost bash[10724]: Done: 0 destroyed, 12 updated, 2 created (0 failed)
Nov 29 23:32:00 SomeHost systemd[1]: stalwart-provision.service: Deactivated successfully.
Nov 29 23:32:00 SomeHost systemd[1]: Finished Stalwart Configuration Provisioning.
```

and the ndjson plan referenced by `/etc/systemd/system/stalwart-provision.service`:
```ndjson
{"@type":"update","object":"BlobStore","value":{"@type":"FileSystem","depth":2,"path":"/var/lib/stalwart/blobs"}}
{"@type":"update","object":"Http","value":{"clientIpSource":"xForwardedFor"}}
{"@type":"update","object":"MtaSts","value":{"mode":"testing"}}
{"@type":"upsert","matchOn":["certificate"],"object":"Certificate","scope":null,"value":{"mail-tls":{"certificate":{"@type":"File","filePath":"/var/lib/stalwart/tls/fullchain.pem"},"privateKey":{"@type":"File","filePath":"/var/lib/stalwart/tls/privkey.pem"}}}}
{"@type":"reconcile","matchOn":["name"],"object":"Domain","scope":null,"value":{"main-domain":{"catchAllAddress":"all@mydomain.com","certificateManagement":{"@type":"Manual"},"dkimManagement":{"@type":"Automatic","deleteAfter":2592000000,"retireAfter":604800000,"rotateAfter":7776000000,"selectorTemplate":"v{version}-{algorithm}-{date-%Y%m%d}"},"dnsManagement":{"@type":"Manual"},"enable":true,"name":"mydomain.com","reportAddressUri":"mailto:postmaster@mydomain.com","subAddressing":{"@type":"Enabled"}}}}
{"@type":"update","object":"SystemSettings","value":{"defaultCertificateId":"#mail-tls","defaultDomainId":"#main-domain","defaultHostname":"mail.mydomain.com"}}
{"@type":"upsert","matchOn":["name","domainId"],"object":"Account","scope":null,"value":{"group-admin":{"@type":"Group","aliases":{"0":{"domainId":"#main-domain","enable":true,"name":"postmaster"}},"description":"Administrators","domainId":"#main-domain","name":"admins","roles":{"@type":"Default"}},"user-info":{"@type":"User","credentials":{"0":{"@type":"Password","secret":"xxxxxxxxxxxx"}},"domainId":"#main-domain","memberGroupIds":{"#group-admin":true},"name":"admin","roles":{"@type":"Admin"}}}}
{"@type":"reconcile","matchOn":["name"],"object":"NetworkListener","scope":null,"value":{"listener-https":{"bind":{"[::]:443":true},"implicitTls":true,"name":"https","protocol":"http"},"listener-imap":{"bind":{"[::]:993":true},"implicitTls":true,"name":"imap","protocol":"imap"},"listener-mgmt":{"bind":{"[::]:8080":true},"implicitTls":false,"name":"management","protocol":"http"},"listener-smtp-relay":{"bind":{"[::]:25":true},"implicitTls":false,"name":"relay","protocol":"smtp"},"listener-smtp-submissions":{"bind":{"[::]:465":true},"implicitTls":true,"name":"submissions","protocol":"smtp"}}}
{"@type":"create","object":"Action","value":{"reload":{"@type":"ReloadSettings"}}}
```
 AFAICT that account upsert looks right.
