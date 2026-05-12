From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 12 May 2026 10:22:55 +0000
Message-ID: <511880.c4429542493@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4429542493
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any active branches working on migrating `services.stalwart` to be compatible with `0.16.x`?
> 
> Might take a stab at it tomorrow, if nobody is working on it.

How is it going, did you end up working on this?

The [declarative deployment](https://stalw.art/docs/configuration/declarative-deployments/) process seems a little more involved than just what is shown in the docs linked above. In particular we would want to run the Stalwart server itself in recovery mode (`STALWART_RECOVERY_MODE=1`), apply the plan, and then run the server in regular mode.
Ideally, nothing should be exposed to untrusted parties during recovery mode in order to avoid any potential security issues.

Additionally, for new deployments where no `config.json` is present, Stalwarts starts into bootstrap mode. This is basically the same as recovery mode, but only the [`Bootstrap`](https://stalw.art/docs/ref/object/bootstrap/) object can be used.
Ideally we'd skip the bootstrap mode entirely for declarative deployments (by setting up a config.json), but I've had some weird issues with that, where for example the `@Admin` role type didn't properly work. I'd have to do some more testing tho, and maybe figure out if skipping initial bootstrap is a valid/intended strategy according to @mdecimus .

Oh and of course we'd want to make sure that the generated `plan.njdson` is valid and reasonable (i.e. results in a good deployment and follows recommendations wrt. execution order etc.). That means having defaults which include a bunch of boilerplate basic setup which is required for a working deployment, and also dealing with ordering of entries.
