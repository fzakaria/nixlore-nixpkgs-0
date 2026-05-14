From: "mdecimus" <mdecimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Thu, 14 May 2026 19:51:45 +0000
Message-ID: <511880.c4454211077@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4454211077
X-GitHub-Login: mdecimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd have to do some more testing tho, and maybe figure out if skipping initial bootstrap is a valid/intended strategy according to @mdecimus 

@lunagl : Yes, bootstrap mode is disabled if a `config.json` is present, which you should create anyway for NixOS. Then also create a default `Domain` object, link it to `defaultDomainId` in `SystemSettings` while also providing the default hostname. Stalwart will insert all safe defaults on the first run, unless you override those in the first CLI run.

> [...] were for example the @Admin role type didn't properly work [...]

@debtquity : All default roles are created on the first run and referenced from the `Authentication` object, see `crates/common/src/manager/defaults.rs`. 

> I have noticed an issue with stalwart-cli apply where Stalwart takes the hash literally as a password

@ungeskriptet  :  Stalwart only accepts password hashes in recovery/bootstrap mode but v0.15.6 will allow them when running in "normal mode" too (but only if the user is an administrator, regular users can't change their passwords to a hash).
