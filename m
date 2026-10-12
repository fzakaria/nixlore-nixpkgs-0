From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 12 Oct 2026 22:12:00 +0000
Message-ID: <552103.c6133556300@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6133556300
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 hours of migrating and mostly troubleshooting
>
> ```shell
> error: Cannot build '/nix/store/vdk15i4ridv02hgsgs19s53by8dvrva3-nixos-manual-html.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/wz07grizcl5z4y7x3x38awfw4s88y4zy-nixos-manual-html
>        Last 25 log lines:
>        >     - module-services-stalwart
>        >
>        > This can happen when an identifier was added, renamed, or removed.
> ```
>
> Mmm. I'm halfway through the migration and can't restart the server with the nixos confg since, well, it doesn't build.
>
> I got past the error with `documentation.nixos.enable = false;`. Now I was able to deploy the config.

how are you importing the new modules? this is probably a remnant of that

> Only problem is it would seem that stalwart-provision.service never ran? The server is still listening on the wrong port... The stalwart-provision doesn't even exist? What? Oh. Importing `(inputs.nixpkgs-stalwart16-module + "/nixos/modules/services/mail/stalwart")` did _**NOT**_ import `(inputs.nixpkgs-stalwart16-module + "/nixos/modules/services/mail/stalwart/provision.nix")` as I expected?? That explains the missing attr errors I had. Ugh.
>
> Cool. Now I get to actually fix the provision errors I made. While my server is down. Great.

yeah i wish there was a way to provision onto stalwart in a way that doesnt require there to be a listener already (and when listeners are being provisioned, now you rely on that to not change)

> ```shell
> bash[718479]: error: upsert operation #11 has an empty `value` map (no objects to upsert)
> ```
>
> Turns out I had an object with empty objects field, which builds but then fails when launching the unit. Neat.

i'll have the lua script filter out empty operations

> ```shell
> bash[720145]: error: Certificate: match property `subjectAlternativeNames` is missing from the object body
> ```
>
> This one I find weird because subjectAlternativeNames is set by the server and [does not need to be provided according to stalwart docs](https://stalw.art/docs/server/tls/certificates/#configuration)... Fixed it with `match = [ "certificate" "privateKey" ];`

`stalwart-cli` resolves matches clientside and applies changes through the JMAP API, rather than `stalwart` handling them serverside

> ```shell
> bash[723134]: ✗ upsert DkimSignature: DkimSignature: create failed for `ed25519` (operation #13): error: invalidProperties |   Failed to validate DKIM signature: DKIM build error (dkim.build-error): reason = Cryptography layer error: InvalidEncoding, details = Failed to build ED25519 key
> bash[723134]: Done: 0 destroyed, 12 updated, 1 created (1 failed)
> bash[723134]: error: DkimSignature: create failed for `ed25519` (operation #13): error: invalidProperties |   Failed to validate DKIM signature: DKIM build error (dkim.build-error): reason = Cryptography layer error: InvalidEncoding, details = Failed to build ED25519 key
> ```
>
> Which I "fixed" by, well, using _automatic_ DKIM mgmt... Now I'm finally able to deploy without errors... But I'm getting a 404 instead of a web UI...

what format is the key? the error is very poor, but i traced it down to the source, where i see that PKCS8 is expected

> So. I though setting `urlPrefix = [ "/" ];` for the Application object was mistaken or something so I instead tried to set `urlPrefix = [];` so that I would get an empty set for urlPrefix [like the example in the docs](https://stalw.art/docs/ref/object/application/#create). Turns out that's a BAD idea since the stalwart-provision service just got stuck, and my deploy timed out. TBF, the docs do specify for urlPrefix that `Type: Set<String> · min items: 1`,

the schema provides `min` and `max` values, i can update the lua script to be stricter about that

> ```shell
> bash -c "until /nix/store/cp8qnyl8i0s62g3a1465i258mf5bcr6k-curl-8.22.0-bin/bin/curl --fail http://127.0.0.1:42111 &> /dev/null; do sleep 0.25; done
> ```
>
> Which now that I think about it is probably a misconfig on my part since I set `enableHsts` to true. Need to use https and proper URL. Woops.

this may be able to be fixed by adding a `useHttps` option to the module

> Aaand I need to reboot the system again because the deploy timed out and the switch to config lock was never deleted. Awesome.

i've had issues with this when it's in that http wait loop. killing the lingering config switch process worked for me (although this was over SSH, YMMV)

either way, perhaps a `timeout` option would be justified

> And now I'm getting a `primaryKeyViolation`. And I need to reboot again cause I `Could not acquire lock`. And now I'm getting the `error: validationFailed | Validation errors: | urlPrefix: must be at least 1 chars` again. So back to serving the app on "/" (which should work???). Aaand stalwart-provision is still hanging forever because the url update I made wasn't applied. Had to kill it. With fire. And I'm still getting a 404. Mmm.
>
> Well. I mucked around, tried `urlPrefix = [ "/account" "/admin" ];` like the official Application, tried to update the app from stalwart-cli, tried to add back the official app resourceUrl and then apply/update... Still borked.
>
> I tried setting the `unpackDirectory`for the Application and was able to notice that nothing actually got unpacked. Even with the "official" url. Okay. I had the wrong "official" url. Cool. I was using [the one mentioned in the docs](https://stalw.art/docs/management/webui/#outbound-network-requirement) verbatim, but that wasn't good the correct one is this one:
>
> ```nix
>                   resourceUrl = "https://github.com/stalwartlabs/webui/releases/latest/download/webui.zip";
> ```
>
> So yeah I'm guessing my initial idea of using the one within nixpkgs with "file://" was flawed since the docs say:
>
> > For deployments where outbound HTTPS to GitHub is not permitted, the WebUI bundle can be downloaded out-of-band, staged on an internal HTTPS server, and the [resourceUrl](https://stalw.art/docs/ref/object/application#resourceurl) on the WebUI’s [Application](https://stalw.art/docs/ref/object/application) record updated to point at the internal location. The general [outbound network requirement](https://stalw.art/docs/management/applications/#outbound-network-requirement) for hosted Applications applies to the WebUI in exactly the same way; it is documented separately here only because misconfiguring it on a fresh install produces the WebUI-shaped 404 most operators encounter first.

hmm, what "one within nixpkgs" were you pointing it at? if it's `stalwart-webadmin`, that wouldn't work, as that is the 0.15 admin application. either way, it expects to be pointed at a ZIP archive

> So yeah. Thanks for the module!

of course!

> I think my mails are intact! Migration successful. 50% uptime in the last 6 hours according to grafana/prom blackbox.

yippee!

sorry about all the frustrations with setting things up! i hope the coming changes will help make things go smoother for you and others in the future
