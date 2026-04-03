From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Fri, 03 Apr 2026 04:58:41 +0000
Message-ID: <502690.c4181888878@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4181888878
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I understand now. For the other overlookers, Pipewire introduced ldac decoding in 1.6. Relevant Nixpkgs PR: https://github.com/NixOS/nixpkgs/pull/492490

Guix is implicitly disabling decoding by not injecting a decoding library.

Arch is disabling that altogether: https://gitlab.archlinux.org/archlinux/packaging/packages/pipewire/-/blob/main/PKGBUILD?ref_type=heads#L98.

Defined here: https://github.com/PipeWire/pipewire/blob/master/meson_options.txt#L132

I feel like ldac decoding is a pretty niche use case. I think it would make sense to disable the feature by default and add an extra `ldac-decoder ? false` input attribute . Any objections?

Edit: testing this idea at https://github.com/NixOS/nixpkgs/pull/506221
