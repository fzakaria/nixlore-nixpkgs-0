From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 17:22:15 +0000
Message-ID: <519148.r4283674353@nixpkgs.nixlore.dev>
In-Reply-To: <519148@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#pullrequestreview-4283674353
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking this up! This should probably target `master` if it’s going to land after branch‐off.

---

I do think we need to handle the warning somehow – it’s probably not load‐bearing for these users to be detected as system users, so @ElvishJerricco’s suggestion of just moving the warning to modules that have issues as a result of it (e.g. homed at least) might be okay. But I think it’s worth trying putting the Nix build user information in `/etc/userdb` drop‐in files instead. I believe that `nss-systemd(8)` will synthesize PAM records for them even when userdb is not enabled, and it seems like both `update-users-groups.pl` and userborn refuse to create users with UID ≥ 30000, so we could likely do that unconditionally without any meaningful fallout.

It would require either filtering out those users out from `users.users` in `nixos/modules/config/users-groups.nix`, `nixos/modules/system/boot/systemd/sysusers.nix`, and `nixos/modules/services/system/userborn.nix` (either with a special case or an option like `asUserdbDropin` or something), or dropping them from `users.users` entirely, though. The latter is probably mostly fine, since they’re already not present with `auto-allocate-uids`, but I can imagine it breaking *something* – e.g. people adding supplementary groups to Nix build users to poke holes in the sandbox. So that might be best to avoid.

(Another caveat: Doing drop‐ins like this would theoretically expose us to the thing userborn guards against, where UID reuse can lead to security issues due to file ownership. There shouldn’t be anything persistent owned by build users to begin with, and nothing else (except perhaps systemd-sysusers?) will allocate UIDs in that range, though, so it’s probably not a real issue.)

Another potential option: systemd [reserves the range 61184–65519](https://systemd.io/UIDS-GIDS/#special-systemd-uid-ranges) for dynamically allocated users (`DynamicUser=`, and I’d guess also systemd-nsresourced, which Nix implementations have looked at using for user allocation). According to that page, 60000 is apparently also the limit that standard `adduser(8)` avoids using UIDs above.

That page also says the following:

> Note for the `DynamicUser=` and the `systemd-nspawn` allocation ranges: when a UID allocation takes place NSS is checked for collisions first, and a different UID is picked if an entry is found. Thus, the user database is used as synchronization mechanism to ensure exclusive ownership of UIDs and UID ranges. To ensure compatibility with other subsystems allocating from the same ranges it is hence essential that they ensure that whatever they pick shows up in the user/group databases, either by providing an NSS module, or by adding entries directly to `/etc/passwd` and `/etc/group`.

I’m not sure whether “other subsystems” means other systemd subsystems (i.e. they still claim exclusive ownership of the range), or whether they anticipate sharing it with other things in general, but we do essentially use the nixbld users as a range of UIDs to allocate transient dynamic users from; “dynamic” may be a more accurate classification than “system”. So it sounds like one option is that we could just move build users to the 61184–65519 range, while keeping them in the normal `/etc/passwd` files, and hopefully things would Just Work?
