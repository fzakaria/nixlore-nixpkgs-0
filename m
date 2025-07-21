From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkwebfont: init at 0.2.0-alpha10
Date: Mon, 21 Jul 2025 06:31:41 +0000
Message-ID: <427063.rc2218312834@nixpkgs.nixlore.dev>
In-Reply-To: <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev> <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063#discussion_r2218312834
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-EN2p8B5bU28p9lRT3uQlwp9DDIskVRvuIFA+M6qPCPY=";
> +    fetchSubmodules = true;
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-hc1oD3JS4ZJM78SpnRQL65MdG3/y5cByDW0Xa3XXojc=";
> +
> +  passthru.tests.version = testers.testVersion { package = mkwebfont; };

```suggestion
  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
```
