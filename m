From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arnis: init at 2.6.0
Date: Tue, 07 Apr 2026 13:20:17 +0000
Message-ID: <505157.rc3045257362@nixpkgs.nixlore.dev>
In-Reply-To: <505157.rc3017221104@nixpkgs.nixlore.dev>
References: <505157@nixpkgs.nixlore.dev> <505157.rc3017221104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505157#discussion_r3045257362
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
> +
> +  # Fail to run in sandbox environment
> +  checkFlags = [
> +    "--skip=map_transformation::translate::translator::tests::test_translate_by_vector"
> +  ];
> +
> +  # Fails on darwin: "...bin/arnis was not found, or is not an executable"

```
arnis> versionCheckHook: /nix/store/3wx3i1mxq9g1a323kjqlb2aggs3g0jv1-arnis-2.6.0/bin/arnis was not found, or is not an executable
```

https://github.com/nartsisss/nixpkgs-review-gha/actions/runs/24080393218/job/70239204847#step:6:2513
