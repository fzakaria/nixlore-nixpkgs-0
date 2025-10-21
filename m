From: "cbarlin" <cbarlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 4.16.0 -> 4.19.0-202505210330
Date: Tue, 21 Oct 2025 08:16:29 +0000
Message-ID: <454083.c3425353885@nixpkgs.nixlore.dev>
In-Reply-To: <454083@nixpkgs.nixlore.dev>
References: <454083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454083#issuecomment-3425353885
X-GitHub-Login: cbarlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > If they are expected to be backwards compatible, then we only maintain a single version of it (e.g. many people are working on fixing the regression with CMake 4.0 right now). I'm not sure if the same rules apply to this, tho.

Makes sense - some tools do have versions like `jdk25`, `jdk21` because the major versions aren't compatible with each other. 

`oc` is mostly a RedHat-specific version of `kubectl` (and I think old versions used to say you could symlink `oc` to `kubectl` even), and `kubectl` has a policy of +/- 1 minor version of the target server being guaranteed to be compatible even though it generally works anyway. I can't find anything in the RedHat documentation for `oc` but I'd wager it's probably similar?

That said, I've probably answered my own question - there's only one `kubectl` despite there being multiple supported versions that would fall outside that range, so it's probably policy not to.

Thanks again though!
