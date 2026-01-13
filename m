From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Tue, 13 Jan 2026 22:41:48 +0000
Message-ID: <479108.c3746896085@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3746896085
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WhatsApp has a web client, right?

Good point, thanks!

> I can’t really recommend using what looks like a project that has been unmaintained for over a year using an unmaintained Chromium fork with a year’s worth of exploits unfixed, especially one that processes untrusted content (messaging platforms are often vectors for exploits). https://wiki.archlinux.org/title/WhatsApp suggests there are many potential alternatives.

Of that list, few are packaged in nixpkgs. Some are forks of forks, some even listed as unmaintained. The first one I tested (zapzap) crashed at runtime (looks like a packaging bug). I also tried `ferdium`, which is packaged, but only via .deb file. And ferdium seems to require a "ferdium" account, not WhatsApp... I'll use the webapp then.

So that was one of 59(?) affected packages. What about the rest? (Another one I have interest in: 'eagle'.)

> We certainly can’t maintain Qt 5 WebEngine (and Qt 5 in general) indefinitely for it, since it doesn’t look likely that upstream will ever move off it. Of course you can always use it from an old Nixpkgs commit, if you accept the risk; it’s unlikely any other vulnerabilities and issues that pile up in its dependency tree will be worse than what’s already there.

Forever is impossible, agreed, but we have a PR now to allow 59 software packages to work for (probably) 6 more months. And it requires opt-in to accept the security risk, so it's not like we _recommend_ using this software.

I don't think we should recommend users to run old pinned nixpkgs.
