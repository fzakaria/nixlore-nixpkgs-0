From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: Propagate qt6 when built withQt6
Date: Fri, 03 Jul 2026 13:38:42 +0000
Message-ID: <536748.c4876885367@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748#issuecomment-4876885367
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That means we (or vtk) should make `find_package(Qt6 ...)` optional?

I'm not sure. `find_package(Qt6 ...)` is present only when somebody explicitly sets `withQt6 = true` (directly or via `vtk-full`), because the default is false in nixpkgs. In that case, it is IMHO reasonable to require additional attributes in dependent derivations.

If we want to modify VTK's CMake files to call `find_package(Qt6 ...)` optionally, dependent project would need to update their CMake files too. And at least for me, it would be easier to add an Nix attribute than to figure out, which CMake logic to implement in dependent packages. Also the change of VTK's CMake files would require non-trivial effort. I looked at it a bit and VTK's CMake files are full of autodetection and metaprogramming, and honestly, I'm not really sure what happens there and how to implement such a change.
