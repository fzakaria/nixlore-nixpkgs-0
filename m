From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Fri, 01 Aug 2025 22:55:14 +0000
Message-ID: <429813.c3145950798@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3145950798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `uv` is working fine. The "error" is caused by using a Python that is a "dynamically linked executable intended for generic Linux environments.

Should we set `UV_PYTHON` environment variable in the `uv` package derivation instead?

Either way, by "not working", I mean the package doesn't work on a non-FHS-compliant system, which is NixOS in this case.  The end user shouldn't have to know the quirks of setting it up.  Thus, it should work out the box in my opinion.

Edit:

`uv2nix` is a good option, but it assumes one is building a project which uses Nix as it's build system.

`UV_PYTHON = "${lib.getExe' pkgs.python3 "python"}";` also has its own issues.  If `UV_PYTHON` is set in the dev shell, `uv.lock` will try to change `source = { editable = "." }` to `source = { virtual = "." }`.  This is not an issue if everyone who's working on the project uses the Nix dev shell.  However, if that's not the case, a.) they would be pined to use different versions of Python interpreter; b.) `uv.lock` can't be synced across the project, since the `source` attribute would keep changing based on what kind of system you are executing `uv` on.

The way I think about `uv` is that it serves as a self-contained Python installer.  Similar to `rustup` for Rust, where you can switch to an arbitrary version of the toolchain.

The only viable solution to this problem is either merge this PR, or as @SuperSandro2000 suggested, mention it in `uv`'s `longDescription` in the derivation.
