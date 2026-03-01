From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Sun, 01 Mar 2026 21:09:35 +0000
Message-ID: <495549.rc2869808019@nixpkgs.nixlore.dev>
In-Reply-To: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2869808019
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "fluvio-cli";
> +  version = "0.18.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fluvio-community";
> +    repo = "fluvio";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

There is a chance that upstream will name a tag with the same name as a `git` HEAD, which can cause issues with this fetcher's fixed output derivation if upstream pushes to that branch. Since we want the tags, which are usually less prone to change, we can use the `tag` attribute that automatically prefixes the value with `refs/tags`, preventing the fetcher from fetching anything that's not a tag.
