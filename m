From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Sun, 21 Jun 2026 15:22:52 +0000
Message-ID: <512268.r4539898559@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#pullrequestreview-4539898559
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the dedication, but I'm really hesistant to having such a low-level tool that is essentially up to us, the people maintaining & developing the test-driver to maintain.

My worries are about maintainership itself, but also the chance of having to debug subtle bugs in our own code that make network debugging even harder inside VM tests. This is not to say that I don't trust this code in particular, but from experience, this feels pretty risky and I'd kinda like to avoid that.

That being said, as you indicated in your TODO-comment, have you reached out to the VDE project? Would be helpful to know what they think and if they'd be willing to take care of this.

> /dev/net/tun is not normally present in the nix build sandbox, and folks have raised security concerns about making it available

Just to get this right, this isn't directly about purity concerns to not have it, but since that might be a vector to escape the sandbox in general (I wouldn't consider the Nix sandbox a security boundary, my point is rather about any sandbox solution passing through this device).

cc @RaitoBezarius who also seemed interested in having a non-sandbox-paths solution for this.
