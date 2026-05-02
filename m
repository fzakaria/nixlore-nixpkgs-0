From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 04:05:19 +0000
Message-ID: <510425.rc3176070870@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3092335637@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3092335637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176070870
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +symlinkJoin {
> +  pname = "pandora-launcher";
> +  inherit (pandora-launcher') version;
> +
> +  strictDeps = true;
> +  # breaks symlinkJoin for some reason, silently makes an empty output
> +  # __structuredAttrs = true;

If this is the only reason the PR is a draft, we don't need to consider it a hard blocker.

We can ignore this ratchet check in exceptional circumstances, like core tooling not working correctly with structuredAttrs.
