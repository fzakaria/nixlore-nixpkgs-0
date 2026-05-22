From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pipx
Date: Fri, 22 May 2026 18:30:02 +0000
Message-ID: <522307.c4521731730@nixpkgs.nixlore.dev>
In-Reply-To: <522307@nixpkgs.nixlore.dev>
References: <522307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522307#issuecomment-4521731730
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this on aarch64-darwin

This is now on hydra.  https://hydra.nixos.org/build/329386632 The aarch64-darwin build is still queued.

The likely cause is https://github.com/pypa/packaging/pull/953 breaking pipx's tests.

A workaround is to add pipx's `test_fix_package_name` and `test_parse_specifier_for_metadata` to `disabledTests` in  `pkgs/development/python-modules/pipx/default.nix`
