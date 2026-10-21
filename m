From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Wed, 21 Oct 2026 15:08:44 +0000
Message-ID: <531687.rc4338478195@nixpkgs.nixlore.dev>
In-Reply-To: <531687.rc4335647552@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev> <531687.rc4335647552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#discussion_r4338478195
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -1,139 +1,246 @@
> [...]
> +    nativeBuildInputs
> +    buildInputs
> +    ;
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  env.USE_BAZEL_VERSION = bazel.version;

After more testing, I had to add a few more `env.USER = "nixbld"`s in the patch, but it should be fixed now.
There was also an error to do with the env var HOME being unset during the build, so that is fixed as well.
