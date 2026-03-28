From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kotatogram-desktop -> tg_owt
Date: Sat, 28 Mar 2026 08:42:04 +0000
Message-ID: <504273.c4147633026@nixpkgs.nixlore.dev>
In-Reply-To: <504273@nixpkgs.nixlore.dev>
References: <504273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504273#issuecomment-4147633026
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is another issue that crops up:

That's because override is needed. WebRTC (tg_owt) has no API stability, newer tg_owt won't work with older tgcalls (as well as newer tgcalls perhaps won't work with older tdesktop).

tg_owt's master tracks WebRTC from Chromium 123 while Kotatogram is still based on tdesktop version that was using tgcalls/tg_owt tracking WebRTC from Chromium 108.
