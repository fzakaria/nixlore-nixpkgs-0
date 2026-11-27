From: "quasi-coherent" <quasi-coherent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: let the kubectl package win $out/bin/kubectl
Date: Fri, 27 Nov 2026 14:24:39 +0000
Message-ID: <555289.c7220747522@nixpkgs.nixlore.dev>
In-Reply-To: <555289@nixpkgs.nixlore.dev>
References: <555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555289#issuecomment-7220747522
X-GitHub-Login: quasi-coherent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status on this?  Frankly I don't understand why whoever wrote this decided it would be a good idea  to symlink `bin/kubectl` to `minikube` in the first place.

What is the point of that?  I can't imagine where I'd be typing `minikube kubectl` so much more often than `kubectl` that I'd rather save on typing out `minikube` than be able to use `kubectl` on its own anymore.  Would more people's setups break if this odd behavior were eliminated than those whose setup is currently broken?

_Edit_: For anyone reading this in the same situation, you can either just drop `minikube` like I did or write `(lib.lowPrio pkgs.minikube)` if installing in home-manager.  If not using home-manager, installing `kubectl` with `--priority 4` (just needs to be < 5) will also avoid the clashing bin paths.
