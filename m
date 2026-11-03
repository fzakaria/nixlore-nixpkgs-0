From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Tue, 03 Nov 2026 13:56:27 +0000
Message-ID: <580634.c6605701897@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#issuecomment-6605701897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange in a very unscientific measurement that was essentially `nix-build` of the test and `diff <(nix-hash result/newtab.png) <(nix-hash result/file.png )` I got 11 samples where the hashes differed and 4 where the hash matched, i.e. the Index of / thing was still rendered.

Now, I think it might be the case that I sometimes caught the window between title updated & rendering done, but I'm questioning whether this is actually nspawn-specific. I'm ccing @booxter nonetheless because they might be interested in being aware of this, but until proven otherwise, I do consider this a general bug in the X11 feature of the nixos test driver. Adding it to my todo-list to check this, but don't expect me to look too soon.

In any case this shouldn't block the chromium maintainers from having a faster feedback test, so I don't think that's a blocker and the maintainers being aware of this is good enough.
