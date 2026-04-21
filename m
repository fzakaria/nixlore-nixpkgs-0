From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Tue, 21 Apr 2026 18:42:31 +0000
Message-ID: <512134.rc3119629776@nixpkgs.nixlore.dev>
In-Reply-To: <512134.patch.3782bfa7bfb9@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev> <512134.patch.3782bfa7bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#discussion_r3119629776
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -128,6 +128,14 @@ let
> [...]
> +
> +  # For compatibility, convert bazelFlags to an array unless we are using structured attributes.
> +  # That is, we ensure that bazelFlags is always an array.
> +  convertBazelFlagsToArray = ''
> +    if [[ -z $__structuredAttrs ]]; then
> +      bazelFlags=( ''${bazelFlags-} )
> +    fi
> +  '';

Use `concatTo`
