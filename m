From: "jeyemwey" <jeyemwey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: use unversioned cmd2
Date: Sun, 15 Nov 2026 09:53:09 +0000
Message-ID: <588340.rc4577901157@nixpkgs.nixlore.dev>
In-Reply-To: <588340.patch.158c58061f18@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev> <588340.patch.158c58061f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340#discussion_r4577901157
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -78,6 +78,7 @@ buildPythonPackage {
>    ];
>  
>    meta = {
> +    broken = lib.versionAtLeast cmd2.version "4";

```suggestion
    # pySim currently requires cmd2 >= 2.6.2, < 4, see: https://gitea.osmocom.org/sim-card/pysim/src/commit/9aa8934da2415b161eb9726adad2ba7b4f35d1a7/setup.py#L24
    # Tracking issue for updating to cmd2 version 4: https://osmocom.org/issues/7118
    broken = lib.versionAtLeast cmd2.version "4";
```
