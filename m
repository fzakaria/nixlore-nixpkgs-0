From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 14 Oct 2026 18:12:19 +0000
Message-ID: <544993.rc4274523340@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4274523340
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +let
> +  # Check if string `x` is a version (e.g. "9.2.0" or "9.2")
> +  # Initial definition
> +  isRocqVersion = x: lib.isString x && lib.strings.match "^([0-9]+)(\\.[0-9]+)*$" x != null;
> +
> +  # Check if the version that is selected will be at most (exclusive) vMax
> +  versionAtMost =

If it's exclusive, wouldn't it make more sense to call it `versionLessThan` or `versionOlder`?
