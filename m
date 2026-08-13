From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
Date: Thu, 13 Aug 2026 15:37:24 +0000
Message-ID: <506002.c5282578562@nixpkgs.nixlore.dev>
In-Reply-To: <506002@nixpkgs.nixlore.dev>
References: <506002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506002#issuecomment-5282578562
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can now also be observed when building against kernel `v6.18.44`. The exported symbol was removed (the allocation is now implicit, and the driver does not need to do it anymore). See https://github.com/torvalds/linux/commit/3f58077457985c622c014f438d8e00dbd03db338

Arguably, that stable kernel update broke semantic versioning rules.

That is for the `drm_fb_helper_alloc_info` error. Looks like with `6.19` there are additional incompatibilities.
