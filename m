From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Fri, 05 Jun 2026 13:05:02 +0000
Message-ID: <527155.c4631786080@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4631786080
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why you are able to build it. Cache?

It shouldn't, I built in a development machine without rustdesk.

Just tried nuking `~/.cache/nix` and the `vendor-staging` build still works:

I attach the build log of `rustdesk.cargoDeps.vendorStaging` for reference:
```
NIXPKGS_ALLOW_UNFREE=1 nix build 'github:NixOS/nixpkgs/6b316287bae2ee04c9b93c8c858d930fd07d7338#rustdesk.cargoDeps.vendorStaging' --impure --rebuild -L
```
[rustdesk-vendor-staging.log](https://github.com/user-attachments/files/28639321/rustdesk-vendor-staging.log)

> There's also a PR already to fix the build

Yes, just wanted to check if a backport was needed and figure out why it broke. @theCapypara could you try the PR and confirm it fixes you issue?

Either way, I'll add the backport since it's a patch release, and it shouldn't hurt.
