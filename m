From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mo-viewer: 1.6.9 -> 1.8.0
Date: Mon, 23 Nov 2026 13:08:42 +0000
Message-ID: <581409.rc4666233363@nixpkgs.nixlore.dev>
In-Reply-To: <581409.patch.9c9a98ac32b3@nixpkgs.nixlore.dev>
References: <581409@nixpkgs.nixlore.dev> <581409.patch.9c9a98ac32b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581409#discussion_r4666233363
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix
> @@ -15,18 +17,37 @@
> [...]
> +      inherit (finalAttrs) src;
> +      nativeBuildInputs = [
> +        jq
> +        yq
> +      ];
> +      postPatch = ''
> +        pushd internal/frontend
> +        jq 'del(.devEngines.runtime)' package.json > package.json.tmp

You could do this with `yq` and delete `jq` in this package, right?
