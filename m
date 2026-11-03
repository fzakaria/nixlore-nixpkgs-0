From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Tue, 03 Nov 2026 19:24:51 +0000
Message-ID: <580634.c6613379150@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#issuecomment-6613379150
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this some more. I was quick to blame anything but chromium itself.

I specifically wanted to get rid of `wait_for_text()`, as it requires `enableOCR` and is very slow in comparison. Given we technically don't really care if `chrome://newtab` does properly render as long as its address bar for `ctrl-l` works, this should be fine, even if slightly awkward.

I will keep this in mind for future changes though.
