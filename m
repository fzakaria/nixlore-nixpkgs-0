From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Wed, 13 Aug 2025 15:34:36 +0000
Message-ID: <433137.c3184417418@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3184417418
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I've tweaked the build of `_7zz` and as a result turned it into `_7-zip`.
It has similar `7z` wrapping to debian's 7-zip package and also matches the wrapping `p7zip` does already.

As a result I adjusted `_7zz` to just override `_7-zip` to replicate it's `7zz` only build. And I adjusted the linkfarm to use `_7-zip` instead.

---

I started calling it `_7zip` (similar to how debian does no dash) but then I thought "we use dashes so why not just `_7-zip` proper`

---

I've tried it by replacing the `weechat/linux.nix` file with the darwin one & adjusting the `package.nix` to feed it the source with the `.dmg` file to force it to use the new `p7zip` replacement to unpack it and it seems to work fine `_7-zip`'s `7z` -> `p7zip` linkfarm & setuphook -> `weechat`

Once I see how many packages are affected I might just start switching out `p7zip` (and `_7zz` usage if people are interested) in this PR

---

Regarding commits I've kept things quite separate so I can move them around in order & squash them however we want later.
I have the old `_7zz` -> `_7-zip` move then fresh creation of `_7zz` as an override in an attempt to get the move recognised by git/github for history/blame etc
