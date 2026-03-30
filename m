From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 19:43:24 +0000
Message-ID: <504471.c4157694776@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4157694776
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Jeez. I did not see them switching and don't think that is legally okay, but I am not a lawyer. The licensing exceptions... What a mess.

They moved from `GPL-2.0-or-later` to `GPL-3.0-or-later`, which should be fine in any case: it’s simply opting to upgrading the licence on the existing code for the new version and opting not to offer their further work under the the GPLv2.

They do, however, sell [commercial licences](https://www.wolfssl.com/license/). That requires them to be the copyright holder of all the code, since otherwise they couldn’t offer a library containing external contributions offered to them under the GPL under a commercial licence. Their [GitHub organization page](https://github.com/wolfSSL#contributing-code) implies that they expect a contributor agreement signed for this, though, which presumably includes a copyright assignment or similar. They do seem to merge some external contributions and I couldn’t find an obvious record of contributor agreements for all of them, but as long as they do reliably obtain those behind the scenes I think they’re in the clear there.

The GPLv2 exceptions do make very little sense, though, regardless of any of this. I don’t feel confident that our right to distribute RPCS3 is on sound legal footing, frankly – and since that’s the only package we distribute binary builds of that pulls in wolfSSL with no alternative, that angles me further towards wanting to get rid of it as much as possible…

> HAProxy is GPL 2 or later, so it should be fine for that. WolfSSL has better performance and footprint compared to OpenSSL in my testing and since I use it and don't consider the maintainance burden on the HAProxy packaging side very high, I'd like to keep it, at least while it stays that way.

FWIW, HAProxy has some discussion of the various TLS stacks they support in [a blog post](https://www.haproxy.com/blog/state-of-ssl-stacks). It seems like AWS‐LC is likely to also be a good option for performance and more feature‐complete for their support – perhaps worth trying?

> as for `ustream-ssl` and `libubox`, it should be no problem to move to mbedtls or openssl. ~I'm not quite sure why they were specifically using woflssl in the first place.~ They are both packages from the Openwrt project, and Openwrt moved back to mbedtls as the default a couple of years ago due to ABI instabilities in wolfssl.

We default to OpenSSL for those packages currently. The Mbed TLS and wolfSSL versions are optional variants used only in `uhttpd`. If OpenWrt prefers Mbed TLS over OpenSSL, we could and perhaps should switch over the default, though that seems orthogonal.

> Actually, the more I think about this, the less I like the idea of this change. It's not a problem having wolfssl as an option. I think the perceived benefit to "security" auditing overhead is minimal-to-non-existant... Think about it, as you point out, hardly any packages are using wolfssl right now.

Low number doesn’t mean low impact: QEMU is a very important package that currently pulls in wolfSSL via VDE, and which has had a problematic licensing situation for months now thanks to the unexpected licence change here. TLS libraries are obviously security‐critical, and reducing our exposed surface area to wolfSSL definitely helps mitigate future risk on both licensing and security grounds.

There is definitely overhead from the security team triaging automated security tracker reports like https://github.com/NixOS/nixpkgs/issues/470470, https://github.com/NixOS/nixpkgs/issues/470471, and https://github.com/NixOS/nixpkgs/issues/479822, including update work like https://github.com/NixOS/nixpkgs/pull/470478, though only complete removal would address that.

Incompatible package configurations can also cause issues if multiple variants get linked into the same executable closure – that’s why it’s very unusual to expose variants like `libubox-wolfssl` as first‐class packages rather than feature flag overrides. That said, I agree that if wolfSSL remains in the tree at all, non‐default optional feature flags are the least risky way it can be consumed; even in that case we should still probably drop the first‐class variants to avoid it unnecessarily ending up in closures like `uhttpd`.

I’d personally prefer to work towards complete removal, though, given that after https://github.com/NixOS/nixpkgs/pull/504446 and this PR, the one thing we distribute linked to wolfSSL is something I worry we may not be allowed to redistribute at all…

> As far as licensing goes, are we really distributing as one piece? If I install a gpl3 package the pulls in wolfssl, then I install a gpl2-only package that uses wolfssl... well wolfssl is already in my store, so it's not going to get pulled again. What exactly are we distributing that violates either license?
> 
> More importantly, for most of these packages, including the ones I am a maintainer on, this is not an issue anyway as they are not gpl2-only.

It is certainly the intent of the GPL that any libraries used must be available under a GPL‐compatible licence; that’s precisely what distinguishes the GPL from the LGPL. See e.g. https://www.gnu.org/licenses/gpl-faq.html#IfLibraryIsGPL, https://www.gnu.org/licenses/gpl-faq.html#LinkingWithGPL, https://www.gnu.org/licenses/gpl-faq.html#GPLIncompatibleLibs for the FSF’s take. Dynamic linking [adds some wrinkles to the picture](https://opensource.stackexchange.com/questions/2157/is-it-allowed-to-dynamically-link-a-gpl-licensed-library-for-commercial-use) – you can argue that the licence violation instead happens on end user machines at runtime during dynamic loading, though this is definitely not the FSF’s intent or interpretation – but `pkgsStatic` exists, too.

All that’s left is the fact that GPLv2 and GPLv3 are incompatible, which is well‐established – to redistribute a GPLv2 program you must offer the entire thing, including its libraries, under the GPLv2, and you cannot offer a GPLv3 library under the GPLv2, since the GPLv3 only lets you redistribute the library under its own terms, which have additional requirements on top of the GPLv2 that you cannot simply strip away.
