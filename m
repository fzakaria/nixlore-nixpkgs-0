From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Thu, 12 Nov 2026 19:25:06 +0000
Message-ID: <586525.c6833676164@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6833676164
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell even without this test app we do test most of what this covers by necessity while building some other packages. Even compiler itself is using itself and the whole `fetchElmDeps` infrastructure to build debugguer and reactor app. But also we have dependencies which contain elm code which is using the compiler and `fetchElmDeps` for its own build. So I'm not really sure what benefit does the test project bring. Sure we can test elm-review and elm-test on it but these projects do have their own test suites which are much more comprehensive so I would argue it would probably make more sense to rely on tests they already include.

Can you try to provide best case for why you think we need this test project and what problems it solves?
