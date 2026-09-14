From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 04:06:45 +0000
Message-ID: <543078.c5658857945@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-5658857945
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment, I think I better understand your ideas.

---

On vkms / uinput / alsa: sadly, those are not namespaced. One would need to put additional demands on the host and then pass devices into test containers (in case of `vkms` it's not a device but `/configfs`). `vkms` doesn't even support multiple instances in 6.18, though apparently it does in 6.19+.

On running nspawn tests on Darwin: I like your suggestion to run nspawn tests in a qemu. This should be more robust than guaranteeing that each and every test case would pass for different backends. I think we should explore this idea.

---

I've updated the series as follows:
- hid xdotool behind `send_key` (which requires mapping between qemu bindings and xdotool);
- expanded commit messages to explain why we can't do namespaces for I/O devices;
- split the fix for `HOME` and `PATH` export - I don't think any current nspawn test case relied on those, which is why the bug was not caught;
- explained why we can't share same wait_for_x implementation right now - there's a bug / omission in qemu implementation where it doesn't confirm Xauth works, and at least some tests (e.g. i3) configure xauth after wait_for_x;
- added brief design doc covering display targets, exporters and viewers;
- addressed your other comments by adding in-code comments where applicable.

---

Looking forward to your comments on the remaining patches - I think there may be some dragons there because of the way I build up abstractions that are expressive enough for later expansion of display types and exporters (I think we may want to - later - express the current `graphical` interactive qemu mode as [VNC exported](https://qemu-project.gitlab.io/qemu/system/vnc-security.html) and reuse the newly added VNC viewer mechanism to attach to it).

Let me know.
