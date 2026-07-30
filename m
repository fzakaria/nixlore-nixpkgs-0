From: "SConaway" <SConaway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Thu, 30 Jul 2026 05:21:40 +0000
Message-ID: <515997.c5126932702@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-5126932702
X-GitHub-Login: SConaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this PR stacked with #520445 to get a fully clean `qt6.qtwebengine` build on Darwin (for `jellyfin-desktop`), I hit one more failure: xcbuild's `xcrun` doesn't implement the real (proprietary) Metal shader compiler, so QtWebEngine's Metal toolchain check always fails at configure time. The build step that actually invokes it (ANGLE's internal shader precompilation) is already disabled elsewhere in `postPatch`, so it's safe to just report the toolchain as present and let configure proceed.

I've filed that as a separate fix here: #547302

With all three of these stacked, `qt6.qtwebengine` and its reverse dependencies build successfully on aarch64-darwin — ran `nixpkgs-review` with no new failures beyond pre-existing, unrelated ones (details in #547302).

Just wanted to chime in and say that your fix is still needed based on `master` from yesterday.
