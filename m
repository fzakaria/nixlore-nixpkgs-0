From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Tue, 16 Jun 2026 21:03:31 +0000
Message-ID: <532397.c4723628729@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#issuecomment-4723628729
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `hardeningDisable = [ "strictflexarrays1" ];` might create some bugs here since it reverts every trailing array in the whole source tree. For an aging suite like Xorg that isn't seeing much active scrutiny these days, that seems like asking for trouble. Xorg has a history of CVEs from out-of-bounds writes anyway.

​Also, running `xauth generate $DISPLAY . untrusted timeout 60` in my Xmonad session on Linux produced no errors or crashes—it went through completely clean. So if we're disabling this, I think it's worth looking into the GCC 'strict_flex_array(N)` attribute to narrow this down to just the specific offending field instead of disabling it for the whole package (though I don't know if Apple's Clang fork will play nice with it on older SDK blocks).

​If tracking down and maintaining an out-of-tree C patch for the specific struct header introduces too much maintenance debt(probably will), the definitive path forward is gating the `hardeningDisable` block strictly to Darwin via `lib.optionals stdenv.hostPlatform.isDarwin.` The xauth test confirms Linux doesn't need this dropped, so we at minimum need to gate that.
