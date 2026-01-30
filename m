From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Fri, 30 Jan 2026 10:26:23 +0000
Message-ID: <427528.c3822987194@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3822987194
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a feature-flag for one part of the PR, but judging by the diff it does not affect the permission changes

> This requires https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3798298956for many, if not most, users of eduroam

Yes, I understood that and I mentioned it in the release notes. It's not something unheard of... you may need to perform some manual step when updating between NixOS stable versions, or if you're on the unstable NixOS channel.

> This breaks at least some uses of enterprise WiFi setup.

https://github.com/NixOS/nixpkgs/pull/484382 addresses this. Breaking the enterprise networks setup is of course unacceptable and that's why I'm adding an option to revert the hardening; but I don't think that mandating proper ownerships of some files is that unreasonable. Still, I could throw in a `CAP_DAC_OVERRIDE` and it would also revert that, if you insist.

> There's no mention of this change or required adaptions in user setup (i.e. cert location & perms) in the release notes.

This is not true, see https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2605.section.md?plain=1#L103. I will nontheless improve the documentations and instructions (see https://github.com/NixOS/nixpkgs/pull/483534) once `enableHardening` is merged.
