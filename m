From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Sat, 13 Sep 2025 09:57:33 +0000
Message-ID: <435587.c3287989245@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3287989245
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this is the correct Fedora equivalent of this bug. 

https://bugzilla.redhat.com/show_bug.cgi?id=1933494

What it states clearly is that *installation of a desktop environment should configure the out of memory killer correctly for that DE*. The Fedora mechanism for that is to install a spin and the spin author is responsible for changing the function of the memory handling. Correctly configured desktop environments have full cgroup separation and put each desktop application into a different cgroup or mutiple cgroups then turn on memory control (in Fedora's case, KDE and Gnome at least have this support). 

So the true bugs here are that:

* in NixOS is that when the system is configured with a desktop such as Cinnamon where the cgroup setup is not yet complete, systemd-oomd is left active when in fact it should be replaced with earlyoomd **even when systemd is otherwise active**.
* Firefox as installed by NixOS is currently too aggressive in it's memory usage when it is in such a DE and various memory control parameters need to be adjusted down in order to avoid damaging system stability (see e.g. **https://bugzilla.mozilla.org/show_bug.cgi?id=1979627#c23** but really there's a missing feature in Firefox as well).
* (this is a Firefox, not Nixos bug - this is one of the key drivers of the need for a workaround) Firefox is working on a memory model where it grabs lots of memory to allow tabs to continue to run. If it wants to do that then it needs to turn on cgroups and memory killing via systemd-oomd, as chromium does, so that the system can recover if it hits heavy memory allocation

Current workaround for these bugs in NixOS

* Run earlyoomd *as well as systemd-oomd* but with configuration carefully designed to prioritize Firefox tabs - see https://bugzilla.mozilla.org/show_bug.cgi?id=1974582#c22
* Turn on Firefox Tab unloader with aggressive configuration as mentioned above (see **https://bugzilla.mozilla.org/show_bug.cgi?id=1979627#c23**)
