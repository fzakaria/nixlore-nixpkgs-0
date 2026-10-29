From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vermin: init
Date: Thu, 29 Oct 2026 21:52:57 +0000
Message-ID: <580660.c6509184361@nixpkgs.nixlore.dev>
In-Reply-To: <580660@nixpkgs.nixlore.dev>
References: <580660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580660#issuecomment-6509184361
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually,
https://github.com/NixOS/nixpkgs/blob/83f8e273c7b5412a336eb375aa867dbfbb38d060/pkgs/development/interpreters/python/mk-python-derivation.nix#L358
makes `toPythonModule` add `pythonMetadataCheckHook` and thus causes a rebuild of `python314Packages.python-discovery`.
@mweinelt This is a problem in general because it also means that `toPythonApplication` actually changes a package. Do we want to enable `pythonMetadataCheckHook` for Python applications as well?
