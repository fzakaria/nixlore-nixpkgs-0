From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:48:43 +0000
Message-ID: <565611.rc4253015682@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253015682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +      git clone --quiet --filter=blob:none --no-checkout --depth 1 \
> +        --branch "$version" "$repo" "$checkout"
> +
> +      oldRev=$(nix-instantiate --eval --strict -A emgucv.opencvSrc.rev | tr -d '"')
> +      newRev=$(git -C "$checkout" rev-parse HEAD:opencv)
> +
> +      # Only touch it when it actually moved: asking update-source-version to
> +      # replace a revision with itself leaves a bogus hash behind.

```suggestion
```
