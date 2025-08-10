From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Sun, 10 Aug 2025 16:16:04 +0000
Message-ID: <431307.rc2265348043@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2265326466@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2265326466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2265348043
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qhotkey/default.nix b/pkgs/development/libraries/qhotkey/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  qtbase,
> +  qtx11extras ? lib.versions.major qtbase.version == "5",

The issue I ran into was that without the line 7, it would try to add `qtx11extras` when invoked for Qt6 via `kdePackages`, even though this package is only present in Qt5. What would be the better alternative in this case?
