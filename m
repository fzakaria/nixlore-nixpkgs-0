From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg-tool: 2025-12-16 -> 2026-07-27, vcpkg: 2026.06.24 -> 2026.07.29
Date: Thu, 20 Aug 2026 16:05:34 +0000
Message-ID: <552097.c5358519419@nixpkgs.nixlore.dev>
In-Reply-To: <552097@nixpkgs.nixlore.dev>
References: <552097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552097#issuecomment-5358519419
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this update work, it needs #540343 and also #548299. Without the CMake update, vcpkg will attempt to download a generic linux build of CMake which fails on nixos, and without the vcpkg update it will fail with this error:

>     /nix/store/[...]/share/vcpkg/scripts/vcpkg-tools.json: error: $ (a tool data file): document schema version 1 is not supported by this version of vcpkg

Is it possible to cherry-pick the change of #548299 in this PR, then wait for the CMake update before merging?
