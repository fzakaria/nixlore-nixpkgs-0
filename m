From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Sun, 01 Nov 2020 12:12:11 +0000
Message-ID: <101979.c720078826@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-720078826
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure which commit broke this. But I performed a git-bisect to try and find a relevant commit. The commit https://github.com/NixOS/nixpkgs/commit/0884027ef56c0e7cac94e1c0a42c2a1610c8ef5c seems to be relevant. It is however quite old, as it is from 2018.

But this could be possible that I did not come across this issue for some time, as I did not develop in C for some time.

I had `stdenv.cc` in my `systemPackages` with `hardeningDisable = all` in my environment. Of course using `nix-shell` or using a compiler from a `mkDerivation` with the `hardeningDisable` set in my `systemPackages` would also have worked fine. However my issue is that the documentation is still incorrect.
