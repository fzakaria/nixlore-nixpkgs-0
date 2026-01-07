From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 07 Jan 2026 20:27:12 +0000
Message-ID: <464322.c3720649410@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3720649410
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR adds the option, but apparently does not enable it for `login`. Is this intended?

Yes, it's intended precisely to maintain backwards-compatibility. Currently the default value of `security.loginDefs.settings.UMASK` is `0077`, but it doesn't get applied because there's no `pam_umask` module, so the effective default is `0022`. This PR leaves the `pam_umask` module disabled by default to preserve this behavior.

In the meantime, we're discussing how best to update the `UMASK` default in https://github.com/NixOS/nixpkgs/issues/346922.
