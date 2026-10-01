From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Thu, 01 Oct 2026 21:32:10 +0000
Message-ID: <522054.c5941052484@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#issuecomment-5941052484
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got to this https://github.com/ibizaman/selfhostblocks/pull/873. It adds a full backup and restore NixOS VM test for Immich:

1. Start Immich
2. Take a backup
3. Create an album (with nothing in it)
4. Take a backup
5. Restore first backup
6. See album is not found
7. Restore second backup
8. See album is found

That PR builds on top of:

- Adding the `before/after backup/restore` hooks to restic and borgbackup https://github.com/ibizaman/selfhostblocks/pull/870
- Adding support for declarative admin user and onboarding flow skip in Immich https://github.com/ibizaman/selfhostblocks/pull/860

A few interesting things:

- The backup test is generic. The service specific parts, like what asset to create in the service (for Immich, an album), are passed as function arguments and can thus be adapted per service. The flow stays the same for each service.
- I took care to only use available API endpoints. No "hack" by toying with postgres directly. I'm hoping this will improve the long term maintenance. This led to some, let's say _interesting_, wait loops in bash which I abhor. These should live in a dedicated cli and some changes should be made upstream to make it easier.
- The flow needs an API key. The user either needs to provide it or it is minted at bootstrap using the declaratively setup admin. I got the idea from https://github.com/applicative-systems/declarative-runtime/blob/main/services/forgejo/module.nix. My implementation is not robust but I'll work on that in due time.

All in all, I quite like this and don't foresee any particular issue in implementing this for other services in SelfHostBlocks.
