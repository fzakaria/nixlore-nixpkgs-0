From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/udev, nixos/stage-1: `hardware.firmwareCompression` and `boot.initrd.compressor` should default based on actual kernel capabilities, not just version
Date: Fri, 22 May 2026 16:59:28 +0000
Message-ID: <523074.c4520898374@nixpkgs.nixlore.dev>
In-Reply-To: <523074@nixpkgs.nixlore.dev>
References: <523074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523074#issuecomment-4520898374
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These options should instead default by querying the actual configuration of the selected kernel (via boot.kernelPackages.kernel.config) and picking a compression algorithm that the kernel understands.

This is not actually possible, and in general it is not possible to *correctly* query the kernel config at eval time. See my message explaining the frustrations of the problem here: https://github.com/NixOS/nixpkgs/pull/512636

(Though, I'm realizing that the first sentence is actually a little wrong)

> When a kconfig is specified in the config argument to kernel/build.nix (a.k.a. manualConfig or linuxManualConfig), then isSet will return true and other queries like isYes will be accurate.

(`isSet "FOO" -> isYes "FOO"` is only accurate insofar as your `config` argument is accurate, which is a fair assumption but isn't actually implemented in any way. The message goes on to explain how `config` and `configfile` are (typically) completely independent, do not represent a shared source of truth, and can be inconsistent with each other)

Regardless, the point is that we currently do not have an effective way to query the kconfig at eval time. We can, at best, do an extremely weak approximation with `isSet "FOO" -> is$Query "FOO"` that will likely be accurate if set but very likely won't be set. The message goes over some steps to take to improve the situation, critically involving making the structured config the source of truth for `config` at eval time to make eval time checks accurate, making eval time checks *fail* when they cannot be accurate, and making more checks *build-time* so they can be accurate.
