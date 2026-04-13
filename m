From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 16:42:43 +0000
Message-ID: <509620.rc3074464771@nixpkgs.nixlore.dev>
In-Reply-To: <509620.patch.4e46e8c45639@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev> <509620.patch.4e46e8c45639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620#discussion_r3074464771
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshmc/package.nix b/pkgs/by-name/me/meshmc/package.nix

Since this wrapper is equivalent to [`prismlauncher`'s](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/pr/prismlauncher/package.nix#L123), you might want to use:
```nix
args@{ prismlauncher, meshmc-unwrapped, ... }:
(prismlauncher.override (
  (removeAttrs args [
    "prismlauncher"
    "meshmc-unwrapped"
  ])
  // {
    prismlauncher-unwrapped = meshmc-unwrapped;
  }
)).overrideAttrs
  {
    pname = "meshmc";
  }
```
