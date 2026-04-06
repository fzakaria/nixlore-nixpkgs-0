From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lmstudio
Date: Mon, 06 Apr 2026 00:10:04 +0000
Message-ID: <503315.c4189773218@nixpkgs.nixlore.dev>
In-Reply-To: <503315@nixpkgs.nixlore.dev>
References: <503315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503315#issuecomment-4189773218
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crertel I can confirm that the app works as expected. It may be that some of the multiple `codesign` lines are not necessary - I didn't test removing any of them to see whether the app would still start, but if that's the case, I don't think that those surplus codesign executions are doing any harm, just a few lost CPU cycles on build.

Unfortunately, I can also now confirm that [the launchd service](https://github.com/rcambrj/nix-macbook/blob/main/modules/darwin/lmstudio.nix#L60) I made _doesn't work as expected_, because it just starts the GUI. I can't seem to find the required `lms` binary [mentioned in the docs](https://lmstudio.ai/docs/developer/core/headless). Like I say, I'm not particularly interested in a nix service at the moment, so no worries there.

I do encourage you to patch the package though :)
