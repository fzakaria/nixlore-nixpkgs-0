From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Mon, 08 Sep 2025 16:18:21 +0000
Message-ID: <433122.c3267039100@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3267039100
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the reason this feels wrong to me is that separateDebugInfo shouldn't change anything outside of the debug output — you should get basically the same executables in the other outputs. If we start telling build systems about it, I think it's quite likely to start affecting other things.

In that case, could we introduce a separate attribute that results in `separateDebugInfo = true` *and* `cmakeBuildType = "RelWithDebInfo";` (or whichever other attributes need to be set for the build system)?

I would like to eventually have debug infos for (almost?) all packages in NixOS. Other distributions like Debian, Fedora or Arch Linux are much closer to this goal already, because they have changed the central build helpers to enable (separate) debug infos.

**Edit:** Fun fact, I just looked through my email inbox and noticed that I already advocated for having debug symbols by default back in 2016 in https://github.com/NixOS/nixpkgs/issues/18530 :) Luckily, the world has moved torwards that goal, so today, this seems much more in-reach.
