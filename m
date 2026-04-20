From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 20 Apr 2026 10:29:38 +0000
Message-ID: <432725.rc3109970190@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r3109970190
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "2.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-tools";
> +    tag = "gz-tools${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-xMFJylj7OnDc7zVWiI4a/mvNpu9scz83F3bGopCt8l8=";
> +  };

Worth adding [`patches/pr-174.patch`](https://github.com/NixOS/nixpkgs/pull/505237/files#diff-ec435d2cd275e18e55f44fbb7d9b75473b38ff87df6bd786b4fd428209b6e7d8) that I have in my implementation at [these lines](https://github.com/NixOS/nixpkgs/pull/505237/files#diff-70ca258a4a28eb1b346d90770d850a2e22185781c2370de48233974c052653b0R29-R34). I've opened a PR upstream in [gazebosim/gz-tools#174](https://github.com/gazebosim/gz-tools/pull/174).

`gz-tools` encodes a non-relative lookup for `libbackward` that fails inside the Nix store once `LD_LIBRARY_PATH`/`DYLD_LIBRARY_PATH` aren't globally populated. 

I found that without it, any error path in `gz sim` segfaults inside backward-cpp instead of printing a stack trace. I found this happened with `gz-sensors` plugin-load failures.
