From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sat, 20 Dec 2025 01:58:47 +0000
Message-ID: <432529.c3677212545@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3677212545
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra That looks like great progress, if iiuc.

> ```nix
>             blocks.restic.contracts.my-nextcloud-backup.input = config.services.nextcloud.fileBackup.input;
> ```
Single linking confirmed?

> ```nix
> lib.mkIf (instance.input != null) (
> ```
This vaguely reminds of the possibility of multi provider support; changing the condition to something else, like `provider` option, `type = enum [];`?
Then `blocks.restic` could be renamed `contracts.backup`.

What's nice about `enum []` is that it supports type merging in a unioning way. (Unlike `submodule`'s type merging which is vaguely intersecting in its merging)
So then you could have a restic module that declares `contracts.backup.<name>.provider` as `mkOption { type = enum ["restic"]; }` and it wouldn't interfere with any other providers!
Limitation: no conditional declarations or imports, so it can't "subclass" the contract without also affecting any contracts it doesn't actually handle. Can be mitigated by prefixing the provider name to any additions, but the option docs and `valueMeta` introspection will look like a Christmas tree ;)

> @roberth's `attrsWith` comment went over my head.

Maybe I should have explained it more, but it's only relevant if you want to nest `attrsOf` directly in `attrsOf`, i.e. `foo.<name>.<name>`. (Same for `attrsWith`)

I hope the rest of my comments is more useful.
