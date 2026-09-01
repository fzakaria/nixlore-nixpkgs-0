From: "DavidFair" <DavidFair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_ga: init -> Alias to qemu:ga, dropping ~1700 requisites for QEMU guest agent
Date: Tue, 01 Sep 2026 23:22:09 +0000
Message-ID: <491484.c5501863001@nixpkgs.nixlore.dev>
In-Reply-To: <491484@nixpkgs.nixlore.dev>
References: <491484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491484#issuecomment-5501863001
X-GitHub-Login: DavidFair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any alias.

My bad, will reword these commits while re-working this PR.... my understanding of Nix has come a long way in 6 months so this is an inexperience gaff. 
I'm also not happy with my own PR in its original form with hindsight too e.g. it should be called `qemu_guest` not `qemu_ga`

> I see value in building ga separately to the rest of QEMU, but in that case shouldn't we also stop building it as part of the main QEMU build, like we did when we separated out wayland-scanner from wayland?

It's a good point, I'm going to advocate for it on three points (also in-case anyone else asks similar):

---

In your example wayland-scanner depends on wayland so it makes sense to package them together. In contrast the guest agent and modules only depend on the kernel + glibc ...etc. 
This makes it a standalone package, no different to a vim definition and building the qemu_kvm host-only libraries, bins, and docs, since both qemu_guest and vim have the same amount of use for those artifacts...

> [...] I see value in building ga separately to the rest of QEMU [...]

Bringing my own personal experience, switching my homelab to Nix it wasn't clear if I needed `pkgs.qemu_kvm`. My personal and professional experience with virtualisation meant I looked at `qemu_kvm` and thought, "ah this has tools such as `virsh` instead of guest agents". I ended up having to pull this repo to check. In comparison something like `pkgs.qemu_guest` was the correct package. IMO consulting the wiki/docs/source code to distinguish them isn't a great experience. 

This also (IMO) makes it easier to reason with packages and future changes for maintainers considering the impact of future changes or if they should enable/disable things in the future. Making them explicitly target two different isolated use-cases reduces the "will this change break users who implicitly rely on it" cases.

The description could steer people to:
`qemu_kvm` : For anything hypervisor related. (Probably need to keep the guest options in for backwards compatibility though...)
`qemu_guest`: For anything for guests/cloud machines (as some people don't realise many Clouds support QEMU guest agent if they want some integrations e.g. quiescing during migrations).

These both derive from:
`qemu_full` Superset that always has every feature enabled. Also good for nested virt where people need both host and guest utils, just want to make a universal build that works, or need everything for troubleshooting.


Finally, apart from creating a new package, which is the only thing that's difficult to undo, this can be refined if it's still not 100% after landing? E.g. we could copy the entirety of `qemu.nix` and strip it down to a `qemu_[kvm,guest].nix` variant if needs be (probably a bad idea though :wink: )

Right advocating done - I'll get off my soapbox....

----

Please let me know if you're happy with the idea to try spinning up a `qemu_guest` package that's fine-tuned to target guests specifically: E.g. `qemu_guest.override{minimal=True}` would only give you the guest_agent, qemu_guest.override{} would imply `minimal=False` and includes anything that can be used on a guest but nothing that's host-only.

Equally if that sounds like a bad move I'm happy to do something else. Happy to go with your call as the maintainer @alyssais , even if it's something completely different?

I have a bit more time and am willing to tweak/rewrite/change this and re-test, even if it takes a few iterations to nail.
