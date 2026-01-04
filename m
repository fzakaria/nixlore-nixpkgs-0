From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libapparmor: fix cross compilation
Date: Sun, 04 Jan 2026 20:34:03 +0000
Message-ID: <476808.c3708404030@nixpkgs.nixlore.dev>
In-Reply-To: <476808@nixpkgs.nixlore.dev>
References: <476808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476808#issuecomment-3708404030
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this specifically caused by the use of `python3Packages = self` or is it because of the `toPythonModule` without `callPackage`?

i think there's nothing problematic with `toPythonModule`. the issue is when we pass packages within `self` into places that want something other than the `pkgsHostTarget` platform, i.e. they want to put the package into `nativeBuildInputs` or `depsBuildBuild` etc. at that point, we have to go through [`self.callPackage`](https://github.com/NixOS/nixpkgs/blob/4e78fb68f65c9bcdf9543cdd01b35c911bf5d283/lib/customisation.nix#L748), which does the splicing.

and yes: i expect there are other failing python packages that could be fixed with this same pattern. just searching for `.override` would probably get you 80% of them.
