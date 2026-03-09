From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Mon, 09 Mar 2026 01:42:25 +0000
Message-ID: <496402.rc2902792690@nixpkgs.nixlore.dev>
In-Reply-To: <496402.patch.137b2ea7443c@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev> <496402.patch.137b2ea7443c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#discussion_r2902792690
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junit_5/package.nix b/pkgs/by-name/ju/junit_5/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    tag = "r${finalAttrs.version}";
> +    hash = "sha256-Cg4ehX4/IVNLsQ0wr4wdRS0rNUABy9VUfwHHyHXwR3U=";
> +  };
> +
> +  mitmCache = gradle.fetchDeps {
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +  };

```suggestion
  };

  __darwinAllowLocalNetworking = true;
```

This is required for mitmCache to work on Darwin. (The reasons for having this behind a flag only on Darwin are beyond me.)

https://nixos.org/manual/nixpkgs/unstable/#building-a-gradle-package
