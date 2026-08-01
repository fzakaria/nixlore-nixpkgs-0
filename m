From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sat, 01 Aug 2026 13:19:49 +0000
Message-ID: <544831.c5151598827@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5151598827
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it fixes https://github.com/NixOS/nixpkgs/issues/195512 which is probably a much more common use case than `overrideAttrs`.

Point taken. My preference is not for preserving the status quo per se, but for staging the transition. I still favor introducing `discord-fhs` first and would like the other Discord maintainers to weigh in

---

The changes in [`a15e3f9`](https://github.com/NixOS/nixpkgs/pull/544831/changes/a15e3f96219b599c223b06020dcfdc5ee474de9b) address my `useFHSEnv = false` concern

One issue remains tho: [`unwrappedDiscord`](https://github.com/sophiebsw/nixpkgs/blob/a15e3f96219b599c223b06020dcfdc5ee474de9b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix#L139-L145) is still stale when [`finalUnwrapped` is returned directly](https://github.com/sophiebsw/nixpkgs/blob/a15e3f96219b599c223b06020dcfdc5ee474de9b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix#L198-L199), affecting Darwin and non-FHS Linux

Refreshing `passthru` in the direct-return branch fixes it:

```nix
else
  finalUnwrapped.overrideAttrs (oldAttrs: {
    passthru = (oldAttrs.passthru or { }) // passthru;
  })
``` 

With that fixed, my technical concerns are addressed
