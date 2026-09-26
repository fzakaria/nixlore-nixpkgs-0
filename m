From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vineflower: init at 1.12.0
Date: Sat, 26 Sep 2026 13:54:33 +0000
Message-ID: <561417.rc4111564485@nixpkgs.nixlore.dev>
In-Reply-To: <561417.patch.8e20168a2ea7@nixpkgs.nixlore.dev>
References: <561417@nixpkgs.nixlore.dev> <561417.patch.8e20168a2ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561417#discussion_r4111564485
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vineflower/package.nix b/pkgs/by-name/vi/vineflower/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ];
> +
> +  mitmCache = gradle_9.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +
> +  __darwinAllowLocalNetworking = true; # required by mitm-cache on Darwin

```suggestion
  __darwinAllowLocalNetworking = true; # required by mitm-cache on Darwin

  # Prefer IPv4 to fix sandboxed Darwin builds.
  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
  };
```
