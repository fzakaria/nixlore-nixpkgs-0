From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyman: add darwin support
Date: Sat, 01 Aug 2026 12:22:57 +0000
Message-ID: <547567.rc3695595134@nixpkgs.nixlore.dev>
In-Reply-To: <547567.rc3692318074@nixpkgs.nixlore.dev>
References: <547567@nixpkgs.nixlore.dev> <547567.rc3692318074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547567#discussion_r3695595134
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
> @@ -0,0 +1,48 @@
> [...]
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [
> +    _7zz
> +    makeWrapper
> +  ];
> +
> +  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";

Tested it, but Proxyman ships an APFS dmg, that `undmg` [does not support](https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/30699353475/job/91367473222#step:6:707). Reverting back to `_7zz` fixes it.

`p4v` dmg is HFS+, hence why it is working there.
