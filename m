From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emscriptenPackages.libxml2
Date: Mon, 23 Mar 2026 15:27:37 +0000
Message-ID: <502641.c4111504665@nixpkgs.nixlore.dev>
In-Reply-To: <502641@nixpkgs.nixlore.dev>
References: <502641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502641#issuecomment-4111504665
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `checkPhase` test also needs to be fixed, `xmllint.o` now seems to be called `xmllint-xmllint.o`, and `.libs/libxml2.a` is only built when `./configure` is ran with `--enable-static`
Changing those makes the building of `xmllint.test.js` succeed, but running it gives no output at all (and exitcode 0) so the test still fails

And I had to mess with outputs / outputMan to get the derivation to finish building
