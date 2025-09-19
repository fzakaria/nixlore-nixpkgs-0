From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Fri, 19 Sep 2025 13:22:26 +0000
Message-ID: <443493.rc2362880164@nixpkgs.nixlore.dev>
In-Reply-To: <443493.rc2355178430@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.rc2355178430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2362880164
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -9,6 +9,7 @@ let
>      version: sha256:
>      let
>        xip = "Xcode_" + version + ".xip";
> +      versionNumber = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" version);

Renaming `version` and changing `versionNumber` back to `version` in the process is acceptable to me.

Still think passing the suffix in (and probably defaulting it empty) is a lot more elegant than hardcoding suffixes but it's not important enough to block on.
