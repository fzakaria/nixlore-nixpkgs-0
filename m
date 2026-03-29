From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 19:03:14 +0000
Message-ID: <504779.rc3006631680@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3006631680
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/frontend";
> +
> +    npmDepsHash = "sha256-cjar6j5Wzh5monp9YxrsrnGDxgjlT+YRFh5mgZcImKI=";
> +
> +    postPatch = ''
> +      chmod -R u+w ..

`chmod -R u+w ..` makes the entire parent tree writable, which is broader than necessary and can mask permission issues. `buildNpmPackage` supports `makeCacheWritable = true;` (or similar targeted adjustments) to avoid recursively chmodding unrelated paths.
```suggestion
      chmod u+w ..
```
