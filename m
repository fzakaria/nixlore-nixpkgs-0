From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfetch: init at 1.0.1
Date: Fri, 25 Sep 2026 18:23:40 +0000
Message-ID: <566894.rc4107430721@nixpkgs.nixlore.dev>
In-Reply-To: <566894.patch.9f39b86cf47f@nixpkgs.nixlore.dev>
References: <566894@nixpkgs.nixlore.dev> <566894.patch.9f39b86cf47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566894#discussion_r4107430721
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfetch/package.nix b/pkgs/by-name/xf/xfetch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.0.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xfetch-cli";
> +    repo = "xfetch";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAtts.version}";
```

There is a chance that upstream will name a tag with the same name as a `git` HEAD, which can cause issues with this fetcher's fixed output derivation if upstream pushes to that branch. Since we want the tags, which are usually less prone to change, we can use the `tag` attribute that automatically prefixes the value with `refs/tags`, preventing the fetcher from fetching anything that's not a tag.
