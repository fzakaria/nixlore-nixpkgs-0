From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 10 Oct 2026 20:35:23 +0000
Message-ID: <552103.c6101914430@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6101914430
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 hours of migrating and mostly troubleshooting
```shell
error: Cannot build '/nix/store/vdk15i4ridv02hgsgs19s53by8dvrva3-nixos-manual-html.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wz07grizcl5z4y7x3x38awfw4s88y4zy-nixos-manual-html
       Last 25 log lines:
       >     - module-services-stalwart
       >
       > This can happen when an identifier was added, renamed, or removed.
```
Mmm. I'm halfway through the migration and can't restart the server with the nixos confg since, well, it doesn't build.

I got past the error with `documentation.nixos.enable = false;`. Now I was able to deploy the config.

Only problem is it would seem that stalwart-provision.service never ran? The server is still listening on the wrong port...
The stalwart-provision doesn't even exist? What?
Oh. Importing `(inputs.nixpkgs-stalwart16-module + "/nixos/modules/services/mail/stalwart")` did _**NOT**_ import `(inputs.nixpkgs-stalwart16-module + "/nixos/modules/services/mail/stalwart/provision.nix")` as I expected?? That explains the missing attr errors I had. Ugh.

Cool. Now I get to actually fix the provision errors I made. While my server is down. Great.
```shell
       > [error] multi-variant type `Credential` does not have variant `File` // (<Account #user-master> as Account::User).credentials[1]
       > [error] match field `urlPrefix` missing // <Application #webui>
       > [error] undefined id: dns-inwx // (<Domain #main-domain>.dnsManagement as DnsManagement::Automatic).dnsServerId
```Okay I "fixed" the errors. Now the deploy failed because of a very precise error:
```shell
bash[718479]: error: upsert operation #11 has an empty `value` map (no objects to upsert)
```Turns out I had an object with empty objects field, which builds but then fails when launching the unit. Neat.

Next error:
```shell
bash[720145]: error: Certificate: match property `subjectAlternativeNames` is missing from the object body
```This one I find weird because subjectAlternativeNames is set by the server and [does not need to be provided according to stalwart docs](https://stalw.art/docs/server/tls/certificates/#configuration)...
Fixed it with `match = [ "certificate" "privateKey" ];`
Now I got a problem with manual DKIM mgmt:
```shell
bash[723134]: ✗ upsert DkimSignature: DkimSignature: create failed for `ed25519` (operation #13): error: invalidProperties |   Failed to validate DKIM signature: DKIM build error (dkim.build-error): reason = Cryptography layer error: InvalidEncoding, details = Failed to build ED25519 key
bash[723134]: Done: 0 destroyed, 12 updated, 1 created (1 failed)
bash[723134]: error: DkimSignature: create failed for `ed25519` (operation #13): error: invalidProperties |   Failed to validate DKIM signature: DKIM build error (dkim.build-error): reason = Cryptography layer error: InvalidEncoding, details = Failed to build ED25519 key
```Which I "fixed" by, well, using *automatic* DKIM mgmt...
Now I'm finally able to deploy without errors... But I'm getting a 404 instead of a web UI...

So. I though setting `urlPrefix = [ "/" ];` for the Application object was mistaken or something so I instead tried to set `urlPrefix = [];` so that I would get an empty set for urlPrefix [like the example in the docs](https://stalw.art/docs/ref/object/application/#create). Turns out that's a BAD idea since the stalwart-provision service just got stuck, and my deploy timed out. TBF, the docs do specify for urlPrefix that `Type: Set<String> · min items: 1`, but I didn't expect a simple misconfig would make the service hang forever. Seems to be stuck on this:
```shell
bash -c "until /nix/store/cp8qnyl8i0s62g3a1465i258mf5bcr6k-curl-8.22.0-bin/bin/curl --fail http://127.0.0.1:42111 &> /dev/null; do sleep 0.25; done
```Which now that I think about it is probably a misconfig on my part since I set `enableHsts` to true. Need to use https and proper URL. Woops. Aaand I need to reboot the system again because the deploy timed out and the switch to config lock was never deleted. Awesome.

And now I'm getting a `primaryKeyViolation`. And I need to reboot again cause I `Could not acquire lock`.
And now I'm getting the `error: validationFailed |   Validation errors: |     urlPrefix: must be at least 1 chars` again. So back to serving the app on "/" (which should work???). Aaand stalwart-provision is still hanging forever because the url update I made wasn't applied. Had to kill it. With fire. And I'm still getting a 404. Mmm.

Well. I mucked around, tried `urlPrefix = [ "/account" "/admin" ];` like the official Application, tried to update the app from stalwart-cli, tried to add back the official app resourceUrl and then apply/update... Still borked.

I tried setting the `unpackDirectory`for the Application and was able to notice that nothing actually got unpacked. Even with the "official" url.
Okay. I had the wrong "official" url. Cool. I was using [the one mentioned in the docs](https://stalw.art/docs/management/webui/#outbound-network-requirement) verbatim, but that wasn't good the correct one is this one:
```nix
                  resourceUrl = "https://github.com/stalwartlabs/webui/releases/latest/download/webui.zip";
```So yeah I'm guessing my initial idea of using the one within nixpkgs with "file://" was flawed since the docs say:
> For deployments where outbound HTTPS to GitHub is not permitted, the WebUI bundle can be downloaded out-of-band, staged on an internal HTTPS server, and the [resourceUrl](https://stalw.art/docs/ref/object/application#resourceurl) on the WebUI’s [Application](https://stalw.art/docs/ref/object/application) record updated to point at the internal location. The general [outbound network requirement](https://stalw.art/docs/management/applications/#outbound-network-requirement) for hosted Applications applies to the WebUI in exactly the same way; it is documented separately here only because misconfiguring it on a fresh install produces the WebUI-shaped 404 most operators encounter first.

So yeah. Thanks for the module!

I think my mails are intact! Migration successful. 50% uptime in the last 6 hours according to grafana/prom blackbox.

But now my webmail client, roundcube, won't let me connect and fails with
```shell
roundcube[2728]: <63954d50> IMAP Error: Login failed for user@website.tld against mx.website.tld from 100.64.0.1. Could not connect to ssl://mx.website.tld:993: Unknown reason
```Might very well be from the fact I had the bright idea of migrating from mx1.website.tld to mx.website.tld during the already complex migration of stalwart. Might be.

Many more hours of troubleshooting

According to an [old github issue on roundcube](https://github.com/roundcube/roundcubemail/issues/7408#issuecomment-2294932433), the very descriptive "Unknown reason" error might be due to a certificate error.
I'm pretty sure the nixos LEGO generated certificates are valid. I even went and deleted the certs and re-ran acme-order-renew for mx.website.tld, so idk. The openssl command suggested by the issue comment I linked above fails:
```shell
80F7FB25467D0000:error:0A000126:SSL routines::unexpected eof while reading:ssl/record/rec_layer_s3.c:698:
80F7FB25467D0000:error:0A000197:SSL routines:SSL_shutdown:shutdown while in init:ssl/ssl_lib.c:2804:
```Tried setting the default certificate in Stalwart to be the one I provided manually in the config options, but I didn't see any change in behaviour thereafter so I'm running out of things to try.

I tried a bunch of things, including but not limited to renewing the DNS entries multiple times, adding a mailExchanger to SystemSettings,  going back to using mx1.website.tld, more DNS and openssl troubleshooting than I can recount.

As it turns out. When I initially switched stalwart over to mx.website.tld, I had forgotten to change roundcube's settings to use that new url. I promptly fixed it and then I forgot that I initially fucked up of course.

BUT the funny thing (pretty cool actually but in this case it bit me hard) about **stalwart is that it auto-blocks IPs** that do funky stuff to its listeners or http endpoints. In this case, unbeknownst to me, it **blocked my local LAN's gateway IP** since roundcube had already spammed the server with the wrong SAN enough to get perma-blocked. Meaning roundcube got this weird error "about certs", but it was actually just straight up blocked by stalwart. And I spent the day chasing wild geese over it. Yay!

**TL;DR I misconfigured roundcube, stalwart blocked my local gateway's IP, fixed roundcube but it was still blocked.**
