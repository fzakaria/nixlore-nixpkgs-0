From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Mon, 05 Jan 2026 17:36:13 +0000
Message-ID: <477098.c3711419557@nixpkgs.nixlore.dev>
In-Reply-To: <477098@nixpkgs.nixlore.dev>
References: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098#issuecomment-3711419557
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is `pkgs/development/interpreters/python/python2/mk-python-derivation.nix` *not* being addressed PR #271387 and its preceding changes.

I was discouraged to modify `pkgs/development/interpreters/python/python2/mk-python-derivation.nix` during review. People suggests that Python 2 is EOL'ed and `python2/mk-python-derivation.nix` is deprecated. However, as the PyPy upstream will keep maintaining PyPy2, I'm not entirely sure what to do.

The quickest fix is simply restructure `python2/mk-python-derivation.nix` to use `lib.extendMkDerivation`. Should I do it?
