From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Fri, 05 Jun 2026 13:17:03 +0000
Message-ID: <447173.c4631876836@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-4631876836
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp this breaks all the use cases we have in Nixpkgs where we rely on being able to set an alternative boot entry as default/oneshot, e.g. most of our LUKS test cases (e.g. `systemd-initrd-luks-tpm2).
>
> Boot entries used to have a predictable ID/name which could be used in bootctl, now the ID is content-addressed but I don't see a way of predicting this hash from Nix.

I have a simple fix, we can just change `bootctl set-default <ESP filename>` in the tests to `${toplevel}/bin/switch-to-generation boot`, which will then set the right default for us. I'm fixing the different tests that rely on this and will put up a PR. No changes needed to the actual systemd-boot-builder code.
