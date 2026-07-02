From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopodder: init at 1.2.1
Date: Thu, 02 Jul 2026 20:21:30 +0000
Message-ID: <537614.rc3515902821@nixpkgs.nixlore.dev>
In-Reply-To: <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev> <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614#discussion_r3515902821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cbrgm";
> +    repo = "gopodder";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-o/iQnr8WLArecRyMttCluuEYwKirKsOJyj5a7tdulVo=";
> +  };
> +
> +  vendorHash = "sha256-iG2IUfBVLQ7P0W4HOiGShVyD4mGUQ0dfGjG4XIYVtWU=";

```suggestion
  vendorHash = "sha256-iG2IUfBVLQ7P0W4HOiGShVyD4mGUQ0dfGjG4XIYVtWU=";
  
  ldflags = [
    "-s"
  ];
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
You might have to also include some extra `ldflags` to make the version check work.
Don't hesitate to grep yourself around the codebase.
