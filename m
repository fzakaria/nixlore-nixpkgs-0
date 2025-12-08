From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: update-script approach
Date: Mon, 08 Dec 2025 11:57:09 +0000
Message-ID: <468956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468956
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Artturin @FlameFlag @Infinidoge @jopejoe1

Due to refactoring in #446990 and rehauling of the update script in #464409, r-ryantm will now update all discord variants across all platforms in one go. This means that we will get PRs like https://github.com/NixOS/nixpkgs/pull/468948 where the title and commit message are `discord-development: 0.0.93 -> 0.0.94` but the actual changes affect multiple variants on both platforms.

Do we think this is a problem?

I know that we used `discord{,-ptb,-canary,-development}: update various` and the like in the past, but we probably can't tell r-ryantm what the commit message should be.


# Potential Workarounds

## Make commit messages more consistent

We could only expose `updateScript` in the stable variant. This would cause `r-ryantm` to always create PRs with the message `discord: x.z.y -> a.b.c`. While the versions would still be inaccurate, it would at least keep the commit prefix consistent.

## Update variants individually

We could adjust the script to only update variants individually. This would not solve this fully, as `r-ryantm` only seems to evaluate nixpkgs using some Linux system, so we would still have to group macOS updates with Linux updates.

There is potential for merge conflicts, but that *should* be unlikely, as there is enough syntactic fluff between the actual values in [sources.json](https://github.com/NixOS/nixpkgs/blob/9adacd99a44d193e4f10001a4554e9698194bd30/pkgs/applications/networking/instant-messengers/discord/sources.json).

---

I would love to hear your thoughts!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468956
