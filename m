From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: fix meta.position
Date: Wed, 22 Oct 2025 20:01:05 +0000
Message-ID: <454659.rc2453212934@nixpkgs.nixlore.dev>
In-Reply-To: <454659.rc2453204448@nixpkgs.nixlore.dev>
References: <454659@nixpkgs.nixlore.dev> <454659.rc2453204448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454659#discussion_r2453212934
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -144,6 +144,8 @@ let
>  
>        passthru = { inherit tests; };
>  
> +      # The recursiveUpdate below breaks default meta.position, so manually override it.
> +      pos = __curPos;

This specific file doesn't actually need `recursiveUpdate`; it has no nested attrs[^1] in its `meta`, so a normal `//` would be fine.

[^1]: all its `meta.*` attributes are themselves non-attrset values, so `recursiveUpdate` would not actually recurse into them.
