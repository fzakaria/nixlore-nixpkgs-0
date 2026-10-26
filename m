From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Mon, 26 Oct 2026 03:47:22 +0000
Message-ID: <566699.c6407770878@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#issuecomment-6407770878
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting it merged and in real-world use is the where everything really matters. Do you have plans to use this?

It's a _building block_ for anything useful. Personally, I have two venues to explore after this one is done:

- **devenvs**: Something slightly less lousy than upstream's https://github.com/ovn-org/ovn-fake-multinode which could also be married to NixOS tests.
- **Incus**: I want to eventually replace my Proxmox setup(s) without losing live migration and other clustered functionality.

---

> Finally, do all these services have to run as root?

Good point, and the answer is _probably not_; but I need to take a closer look at ovn-controller which may need additional capabilities in some scenarios (e.g. dynamic routing where it has to create VRFs via netlink). [The upstream list is rather wide](https://github.com/openvswitch/ovs/blob/ba8649c1c3aec12a6f93877064c40d63ebbf3545/lib/daemon-unix.c#L804-L812) but this part was inherited from Open vSwitch when OVN was forked, and I don't know if we actually need all of the listed capabilities in ovn-controller. I may need to do some code spelunking to justify narrowing it down.

Open vSwitch has to be root though, and ovn-controller has to talk to its management sockets, so we'll need to set up a common group for `openvswitch`.

---

It will take a bit of time to polish the module though. I think at this point it's better not to rush this new module in 26.11 but take a bit more time and shape it properly for 27.05.
