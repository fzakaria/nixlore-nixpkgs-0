From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sun, 26 Apr 2026 19:15:28 +0000
Message-ID: <504471.c4322799294@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4322799294
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This really feels like someone searching for a problem - whether that's true or not, I can't know, nor does it matter.
> 
> Do we need to remove all gpl3 libraries in nixpkgs because someone might accidentally include one as a dependency for a gpl2 package? Are all crypto libraries less popular than OpenSSL a problem since they increase the "exposed attack surface"?

I stumbled upon this situation when testing QEMU builds, finding out they were broken, and learning that our QEMU build had been a licence violation for months without anybody realizing. I don’t go out actively looking for licensing issues, but they do seem to have a habit of finding me :)

I don’t think there’s any issue at all with having GPLv3 libraries in the tree, of course. In this case it’s not an accident, though – wolfSSL was offered and advertised under GPLv2, used by GPLv2 projects, and it was perfectly fine until a CVE resulted in having to choose between high‐severity vulnerabilities and copyright violations.

But, yes, if you have a system whose security already depends on three cryptography libraries and then you add a fourth on top, that adds cost, in terms of exposure to vulnerabilities, the need to triage them and handle updates, and the general maintenance burden any package has. For what it’s worth, the Mbed TLS support in VDE was added by an Arch maintainer specifically because they have almost nothing that links to wolfSSL and wanted to avoid the maintenance burden and security exposure of an additional TLS library. So I’m not the first to take the cost‐benefit trade‐off into consideration.

Anyway, I emailed wolfSSL with my licensing concerns from https://github.com/virtualsquare/vde-2/issues/69#issuecomment-4157480652 on the suggestion of their employee there. It took them three weeks to reply and they somehow managed to subscribe me to their marketing list in the process, but unfortunately all they eventually said was:

> Hi Emily,
>
> Our legal team is confident in our interpretation.
>
> Our exception list for GPLv2 is here -> https://github.com/wolfSSL/wolfssl/blob/master/LICENSING#L8
>
> Let me know if you have any additional questions or requests.

Sadly, they didn’t elaborate on what their interpretation *is*. I think it’s clear that the licensing ambiguity here is calculated and they’re not going to go on the record explaining their position about how it’s meant to work. That’s unfortunate, from the standpoint of being good FOSS citizens, but it’s understandable; ultimately, the GPLv2 requires you to be able to offer a program and all of its dependencies to third parties under the GPLv2, so there are only two possible outcomes here:

* wolfSSL is effectively available under `GPL-2.0-only` for all projects, as anyone receiving a GPLv2 copy of wolfSSL as part of the source for a program in their exception list is entitled to exercise their rights under the GPLv2 to redistribute it freely under those terms. Therefore, their relicensing was ineffective. I believe this is the natural consequence of their exception policy as written, and would solve all the licensing concerns here. However, it’s clearly not the intention of the wolfSSL upstream, or they wouldn’t have bothered relicensing at all, and would have had a clear answer to my questions. So it seems risky to rely on this, absent legal advice.

* wolfSSL is only `GPL-3.0-or-later`, and the GPLv2 exceptions are ineffective. This means that any `GPL-2.0-only` package pulling in wolfSSL would be a licence violation to redistribute.

One of these implies something that the upstream would really prefer to avoid, and the other one puts any project or distribution relying on the exceptions at legal risk. A secret third thing would involve an interpretation of the GPL rather different from how the FSF and others interpret it, and be hard to explain without contradiction; I probably wouldn’t want to go on the record if I had come up with such a legal theory to rely on, either, especially if it might provide loopholes for commercial users to circumvent the GPLv3 restrictions…

So, indeed:

> Just change the gpl2-only packages to not link against wolfssl and call it a day.

However… the three packages we have in the tree that have a hard requirement on wolfSSL with no upstream alternatives are:

* `rpcs3`, which is `GPL-2.0-only`.
* `lightway`, an `AGPL-3.0-or-later` VPN client which doesn’t use our package but instead vendors its own version.
* `art-standalone`, which is already not built on Hydra because of licensing uncertainty, and about which see below.

The one thing we build on Hydra and redistribute from the cache that can’t be easily switched to use a different library is something that is at risk from the dodgy exception mechanisms! So we probably need to stop building RPCS3 on Hydra. (`lightway` seems to not be great at keeping their bundled wolfSSL version up to date, which is a bit scary for a VPN client, but I’ve included a version bump which brings it to the current latest version, replacing the previous commit I had adding `meta.knownVulnerabilities`.)

The remaining users divide into three packages from OpenWrt which pull it in by default but don’t need to:

* `uhttpd`, which would be the one remaining leaf package built on Hydra using our wolfSSL packaging, which pulls in…
* `libubox-wolfssl`, which also exists as `libubox` and `libubox-mbedtls`, all of which wrap around…
* `ustream-ssl-wolfssl`, which defaults to OpenSSL with `ustream-ssl`, and for which, per https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4155679507, the upstream default is Mbed TLS, which we also have as `ustream-ssl-mbedtls`.

and packages which only offer it as an optional, off‐by‐default feature:

* `riemann_c_client`, which also supports GnuTLS, which per https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4148835695 is the primary library used upstream.
* `curl`, which defaults to OpenSSL and also supports GnuTLS and Rustls in our packaging, and also supports [LibreSSL, BoringSSL, AWS‐LC, QuicTLS, and Mbed TLS upstream](https://curl.se/docs/ssl-compared.html). OpenSSL has the widest supported feature set; our default package configuration uses OpenSSL with nghttp3 + ngtcp2 for QUIC, as one of [upstream’s recommended configurations](https://daniel.haxx.se/blog/2026/01/17/more-http-3-focus-one-backend-less/).
* `haproxy`, which defaults to OpenSSL and also supports LibreSSL and AWS‐LC in our packaging, and also supports BoringSSL and QuicTLS upstream. Upstream recommends OpenSSL in their defaults, although has expressed [concerns about OpenSSL 3.0’s performance and its QUIC support](https://www.haproxy.com/blog/state-of-ssl-stacks). In the same post they say that they ported to wolfSSL’s OpenSSL compatibility layer with support from wolfSSL, and that it performs well but lacks support for some features.

So the main packages we’d want our wolfSSL package for are RPCS3, which is affected by the licensing mess here, and `art-standalone`. The other users are packages which can optionally use it, but for which none of the upstreams promote it as a particularly preferred option, and the two main ones support every TLS library under the sun.

I’ve updated this PR to drop our wolfSSL package as a result; I was hoping for a positive response on the licensing concerns, but it seems clear that we’re not going to get clarity here, and I’ve spent enough time on this already that I really don’t feel like asking the FSF/SFC/whoever to try and engage with wolfSSL to get some clarity here. I will try to find some time soon to reach out to other distributions packaging wolfSSL linked against GPLv2 applications and to RPCS3; it seems like Arch also missed the relicensing and still has their package marked as `GPL-2.0-or-later`, and since they were the ones who upstreamed Mbed TLS support to VDE to avoid the dependency in the first place I imagine they’ll want to take advantage of that.

I’ve switched RPCS3 to use its vendored copy of wolfSSL – insofar as the tightly‐scoped exception works, the safest way to take advantage of it is to use the copy bundled with RPCS3, and let them handle any future licensing changes; besides which, it already vendors a bunch of other libraries anyway – and marked it as `lib.licenses.unfree` to keep it off Hydra, in case the exception is actually void due to the contradictory licensing. That leaves `art-standalone`.

@onny

It looks like `art-standalone` uses wolfSSL to replace the upstream Android use of Conscrypt and its dependency on BoringSSL. Going through the list of [known‐working Android applications](https://wiki.postmarketos.org/wiki/Android_Translation_Layer/known_working_open_source_applications), it seems `android-translation-layer` unfortunately crashes with both NewPipe and AntennaPod before they even try to use TLS, so it’s pretty hard to test this functionality at all.

Even `compose_demo_app.apk` from [upstream’s collection of test apps](https://gitlab.com/android_translation_layer/atl_test_apks/-/tree/master?ref_type=heads), which doesn’t crash, already fails to talk to the Google Books API with an `javax.net.ssl.SSLHandshakeException: certificate verify failed (error code: -188)` error – the only thing I could find about that error code online involved [an issue talking to Firebase API servers with wolfSSL](https://community.st.com/t5/stm32-mcus-embedded-software/not-able-to-handshake-with-firabase-and-azure-servers-with/td-p/795383), so I guess that the use of wolfSSL in `art-standalone` is actually causing an incompatibility with Android here?

I was hoping to try giving it a different JSSE provider (getting Conscrypt and BoringSSL working would be the most compatible option, but likely not the only one), but… since it seems like there’s no way to validate that, I’ve just pushed a commit patching out the wolfSSL requirement. Since the official Android runtime doesn’t use wolfSSL, there shouldn’t be any need for a hard dependency here in the future, but currently it seems like `android-translation-layer` – or at least our packaging of it – doesn’t work reliably enough to make use of the dependency anyway.

If you know of any way to successfully exercise the TLS functionality with `android-translation-layer` I could show you some of the other test patches I had tried before giving up, but it seems like at least for now patching out the dependency is unlikely to cause any practical impact.
