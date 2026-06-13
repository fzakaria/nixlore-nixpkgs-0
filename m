From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 26.2.3 -> 26.6.1
Date: Sat, 13 Jun 2026 22:08:40 +0000
Message-ID: <531078.c4699938288@nixpkgs.nixlore.dev>
In-Reply-To: <531078@nixpkgs.nixlore.dev>
References: <531078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531078#issuecomment-4699938288
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conversation with Xytovl in the LVRA Discord server:
What are the `GIT_COMMIT` and `GIT_DESC` cmake flags for? Would there be any side-effects if the values I pass are in the form of `vX.Y.Z`?

> GIT_DESC is used for pretty printing versions (logs, dashboard)
> GIT_COMMIT is used for fetching the APK, except if GIT_DESC looks like a tag > (https://github.com/WiVRn/WiVRn/blob/master/dashboard/apk_installer.cpp#L40)
>
> If possible, GIT_COMMIT should remain a sha, but for tags this has no effect
> GIT_DESC should be the actual git tag being used

hm okay, so in my case at least, I don’t have to worry about what COMMIT is because DESC is the release tag, in terms of functionally at least

> That's right, I don't know if I can easily remove the GIT_COMMIT requirement for tag builds

So we don't need to worry about the value of `GIT_COMMIT` and can leave it as is because DESC is already the release tag. Functionally this shouldn't have any side-effects.

I also decided to address https://github.com/NixOS/nixpkgs/issues/514926 in this PR. It builds, and I tested it in Beat Saber for a bit (with an NVIDIA GPU):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `67a2cb0ba141df83a9b5625b54d0a9023ebd05f2`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- envision

  :white_check_mark: 1 package built:

- wivrn
