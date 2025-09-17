From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Wed, 17 Sep 2025 11:19:55 +0000
Message-ID: <443493.rc2355178430@nixpkgs.nixlore.dev>
In-Reply-To: <443493.patch.32dbba77cbc3@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.patch.32dbba77cbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2355178430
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

I'm not sure about smuggling this information in the `version` string. I think it'd be OK to add a `suffix` argument, which'd be an empty string for all the previous versions. Then you can simply add the `suffix` to the `xip` string, rather than strip a number of potentially varying suffixes over time.

Might be worth switching to a set argument at the same time so we can have a default suffix. Though there's no nice way to make either change backwards compatibly so I don't feel strongly either way.
