From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootspec: honor boot.kernel.enable
Date: Thu, 11 Jun 2026 14:29:28 +0000
Message-ID: <530717.c4681644672@nixpkgs.nixlore.dev>
In-Reply-To: <530717@nixpkgs.nixlore.dev>
References: <530717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530717#issuecomment-4681644672
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the conditional should just be `kernel.enable || initrd.enable` then?

I think it should be only the kernel then, since a kernel is mandatory, but an initrd isn't.

But I wonder if this is really needed, we can also just accept that the generated bootspec is not technically valid when the kernel is missing, and generate it anyway. Incidentally, this would let us use it to pass config to things like nixos-init also in situations where we don't have a kernel, whereas otherwise we'd need to generate a different bespoke config file for that.
