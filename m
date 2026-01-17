From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sat, 17 Jan 2026 19:35:31 +0000
Message-ID: <480392.c3764246031@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3764246031
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the author of one of these packages, I'm fairly sure I just copied my code from some other Python package; I mostly understand the differences between the different buildInputs options as abstract concepts, but it hasn't yet managed to seem intuitive.

I don't have opinions about whether the correct fix is making `wrapPython` cross-aware, so it correctly handles things regardless of where it's used (within reason), or to put the dependencies in the right place. If the fix is to move it from `nativeBuildInputs` to `buildInputs`, however, I think that fix should be made as a single treewide commit to as many affected packages as possible.

FWIW, it looks like the reason @Sigmanificient is finding so many packages doing this is `mkPythonDerivation` -- as used by `buildPythonPackage` and `buildPythonApplication` -- always adds `wrapPython` to `nativeBuildInputs`: https://github.com/NixOS/nixpkgs/blob/b331f154e572f6daf3dc399dbc9101117632fd01/pkgs/development/interpreters/python/mk-python-derivation.nix#L292-L297
