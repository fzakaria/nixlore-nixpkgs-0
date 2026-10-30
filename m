From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: do not pull in python on Windows
Date: Fri, 30 Oct 2026 15:54:49 +0000
Message-ID: <580968.c6527110767@nixpkgs.nixlore.dev>
In-Reply-To: <580968@nixpkgs.nixlore.dev>
References: <580968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580968#issuecomment-6527110767
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use `lib.meta.availableOn stdenv.hostPlatform python3` for this?

I considered that to just basically say "best effort to include python, if not - whatever". I think it would have to be a combination of `availableOn` and `!broken` (something like [this](https://github.com/NixOS/nixpkgs/blob/33c5addbc340d8f90fe655c4896974a99cee7cc1/pkgs/by-name/li/lib25519/package.nix#L8-L9)) - I was kind of hoping there was a `lib.meta` function that takes both `availableOn` and `broken` into account, but I don't think that exists? 

~Edit: is the example linked above actually correct? In cross that would check if the package is available on the host but checks if the build package is not broken?~
Editedit: This is actually correct - if the package is used for the build then we can check `buildPackages.pkg.meta.broken` instead.

Also, [`meta.broken` is currently maybe not reliable](https://github.com/NixOS/nixpkgs/issues/580965); in this case it would work for the Python interpreter `cpython` which still uses `meta.broken` directly, but I think that is a prime example of [migrating to `meta.problems`](https://github.com/NixOS/nixpkgs/pull/581027) because we have two distinct conditions why the package could be broken. So using `meta.broken` directly could cause unexpected regressions until that is fixed / clarified.
