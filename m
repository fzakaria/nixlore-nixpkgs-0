From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Tue, 30 Sep 2025 23:02:41 +0000
Message-ID: <446105.c3354058982@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3354058982
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to provide a package that depends on torch + has a shellHook setting up torch's compiler env vars for ease of use without requiring baking in the general case?

I may be dreaming, but I recall seeing a PR last week where the author... was adding a custom `.pth` file to `site-packages`, which would import `os` and set `CC`/`CXX` on interpreter startup! I think the implementation was broken (it may have been an ai slop), but I believe the approach can actually work.

This way we wouldn't have to pass any special flags to the python wrapper, and we wouldn't have to set `CC`/`CXX` in the shell, but only limit the effect to `python`, and only when the magic output is included in the `withPackages` predicate. Wdyt?
