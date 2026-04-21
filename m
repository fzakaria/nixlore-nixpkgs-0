From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 10:29:13 +0000
Message-ID: <511825.rc3116768696@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115507392@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115507392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3116768696
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zjframes.nix b/pkgs/by-name/ze/zellij/plugins/rust/zjframes.nix
> @@ -0,0 +1,8 @@
> +{ callPackage }:
> +(callPackage ./zjstatus.nix { }).overrideAttrs (old: {
> +  pname = "zjframes";
> +
> +  meta = old.meta // {
> +    description = "Toggle Zellij pane frames based on different conditions";
> +  };
> +})

zjstatus and zjframes are contained in the same repository, but as different crates. This file overrides zjstatus with a different pname, which results in a different `--bin=${pname}`

Added it as a comment in that file
