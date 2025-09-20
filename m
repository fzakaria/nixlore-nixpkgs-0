From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose is user.isEffectivelySystemUser to allow <1000 uid for isNormalUser?
Date: Sat, 20 Sep 2025 03:27:12 +0000
Message-ID: <444512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444512
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I've to match another systems uid and gid (because of a stupid bug in a fuse module that ignores uid and gid when allow_others isn't set, but setting it breaks all permissions as it then overwrites all permission bits which git doesn't like)...

And as "isSystemUser = true" for my regular user isn't exactly a great idea and using isNormalUser doesn't work with a uid of e.g. 501 I'd like to ask if exposing something like the isEffectivelySystemUser from here https://github.com/NixOS/nixpkgs/blob/d2ed99647a4b195f0bcc440f76edfa10aeb3b743/nixos/modules/config/users-groups.nix#L1134-L1153 would be possible.

Or would allowing to pass these checks by using `lib.mkForce` on the `user.uid` property be better?

I'm open for alternative solutions but so far I haven't seen any as the intended way would be to just use the mount options "uid" and "gid" which don't work here sadly...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444512
