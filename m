From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 22:12:01 +0000
Message-ID: <454837.r3372991970@nixpkgs.nixlore.dev>
In-Reply-To: <454837@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#pullrequestreview-3372991970
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems fine as an incremental improvement. I didn’t test the build, because it scares me.

`xcbuild` being inadequate could indeed be a problem. Swift Build includes a FOSS implementation of the Xcode build system which should solve this, but it’s waiting on @reckenrode to finish his Swift 6.2 work for 26.05 before it’ll be available for us. I am not sure if our SDK can be used with the Xcode `xcodebuild(1)`; I think in theory it should be possible, but IIRC Randy had to adjust the SDK to work with Swift Build, so there may be annoying complications. Still, it’s probably worth trying, or even just patching around `xcbuild` issues for now; I doubt the contortions for that could be worse than the ones this currently has to use. Otherwise, Swift Build should do the trick.

FWIW, it looks like the r181.2 prerelease isn’t affected by any of the remaining vulnerabilities, so we could probably bump to that.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
