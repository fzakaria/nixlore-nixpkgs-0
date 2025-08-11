From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Mon, 11 Aug 2025 04:55:10 +0000
Message-ID: <432439.c3173270891@nixpkgs.nixlore.dev>
In-Reply-To: <432439@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439#issuecomment-3173270891
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I changed the test quite extensively to not switch TTYs (since the whole test will exit if a subtest fails, I did not see why it was necessary, and it simplified it a lot) and added tests for the first boot flow (both running through it and checking it's absent if a regular user already exists), adding SSH keys, escalating to root, deactivating the home area, then finally logging in from another machine over SSH and decrypting the home area from a password supplied there. (I tried using `sshpass` but it looks like the systemd-homed password query is implemented after SSH authentication, not during, so I had to send the password as chars instead)

I also added a warning if userdb/homed is enabled and users with UIDs above 1000 exist. These users completely break the first boot user creation flow, causing it to be skipped entirely. I didn't see it in first tests since I made a VM from my existing system config, which had `auto-allocate-uids` and so no users with UIDs >= 1000 existed, so it ran fine. The commit message for the warning has a long description of it as well, and I included extra guidance for Nix build users since that's the most common users that are above 1000.
