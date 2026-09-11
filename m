From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 11 Sep 2026 15:12:49 +0000
Message-ID: <543078.c5636559514@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-5636559514
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry for the delayed response here. I wanted to take some time to think about this, and yesterday was kind of swamped.

I agree that abstractions are good: tests should be "pressing a button", not "calling xdotool". I think the existing `_managed_screenshot` method is a good example of this.

I do believe that what these "press a button" or "take a screenshot" methods do under the hood should do things at the lowest level possible. For instance, in the nspawn scenario, could we simulate keypresses with [`uinput`](https://docs.kernel.org/input/uinput.html), a virtual display with [`vkms`](https://docs.kernel.org/gpu/vkms.html), or a virtual soundcard with `[i-don't-know]`? The answer might be "no" to all of these (I fear that `uninput` doesn't nicely with namespacing, I think it's a kernel singleton. Perhaps the same with ALSA. I don't know about `vkms`).

(Again, none of this may be possible, and I'm just wishing Linux could do things it cannot. I do think it's worth a little investigation, as it would minimize discrepancies between the qemu and nspawn backends, and simplify the test driver itself.)

> I'd argue it's a mistake that the interface to define test machines (nodes) is different depending on the target backend.

I agree with you. We did discuss this during the design/implementation of the nspawn backend, and we do like the thought of "nodes" eventually something abstract rather than "qemu". We just feared there would be some dragons here, and didn't want to take it on in our first pass.

> you can then have the test driver transparently routing the test execution to the first preferred backend that provides these capabilities - or allow the user to pick the backend if necessary

I agree, this sounds like a good north star, but I do quibble with this next point:

> When I'm on Darwin, I don't actually care if my test case doesn't execute as nspawn, but I care that I no longer can run the test at all. This is a regression. I'd want my test framework to transparently fallback to a preferred backend for the platform (that would match capabilities required by the test case).

If I understand correctly, you'd want the same test to use nspawn machines on Linux, and qemu machines on Darwin? I'm not sure that I'd want us to design a test framework that behaves so wildly differently on different platforms. This seems like a recipe for writing tests that work on one platform but not the other. Given that Darwin must run QEMU anyways, why not run the nspawn nodes inside of a single QEMU instance? That would keep the codepaths a *lot* more similar on Linux/Darwin, and would still have some performance benefit on Darwin (running 1 QEMU for the whole test rather than N QEMUs).

> I can expand on this further later (probably in a document - do we practice rfcs here?) [...] we'd need to define and agree on the direction before I spend more time on this topic

I'd hope we could land some version of this PR without blocking on a more dynamic backend design.

After some more time and writing up this comment, I'd just like to see some research establishing that `vkms` (or something like it) isn't an option for us here. If it's not, and framebuffers like xvfb (or whatever equivalent on wayland) are our best option, then I think we could land this PR pretty much unchanged. The only thing I'd suggest is to abstract away the xdotool stuff (perhaps the existing `def send_key(self, key, delay, log)` method would be appropriate?)

If you are motivated to push on a "dynamic backend selection", then yeah, starting with a RFC might be best. I think a draft PR (perhaps just with a markdown file rather than code) might be the best way to do that.
