From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Tue, 29 Sep 2026 15:29:03 +0000
Message-ID: <546987.c5893346899@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5893346899
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I understand the concern. It seems that the DUMP_WILL_BE_NOTREACHED macro is always followed by a fallback. In the case of the pointer of the original issue, failing to find the corresponding bitmap will result in an empty bitmap being used. https://source.chromium.org/chromium/chromium/src/+/main:ui/base/resource/resource_bundle.cc;l=227-229;drc=78e78403ceca65207ef09360675b0fe86454ee6e?q=resource_bundle.cc&ss=chromium%2Fchromium%2Fsrc

It seems upstream differentiates with another macro NOTREACHED which does not need the fallback and triggers an unconditional crash https://source.chromium.org/chromium/chromium/src/+/main:url/gurl.cc;l=167-170;drc=4fc13c5ad1a034be2e6528404cc569b51c7b9299?q=DUMP_WILL_BE_NOTREACHED&ss=chromium%2Fchromium%2Fsrc

So disabling sanitizers in build will not allow null pointer dereferences or such things.
