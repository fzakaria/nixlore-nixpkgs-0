From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Sun, 31 Aug 2025 14:18:59 +0000
Message-ID: <438541.rc2312483170@nixpkgs.nixlore.dev>
In-Reply-To: <438541.r3171647819@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev> <438541.r3171647819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#discussion_r2312483170
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pname = "mado";
> +  version = "0.3.0";
> +
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://github.com/akiomik/mado/releases/download/v${finalAttrs.version}/mado-${os}-${arch}.tar.gz";
> +    sha256 = hash;
> +  };

```suggestion
  src = fetchzip {
    url = "https://github.com/akiomik/mado/releases/download/v${finalAttrs.version}/mado-${os}-${arch}.tar.gz";
    hash = {
      x86_64-linux = "sha256-Os6Y3F6c1/YN5Pt4KO3izsytl4PRXaKxYQom9R8AoIM=";
      aarch64-linux = "sha256-KG9K5Ggke58wxUX1tPzkDTIHxRXgL9dvE/DIs+ITIWM=";
      x86_64-darwin = "sha256-pHnPgmdlZfAl13qpauppVc05U0G+5WBboLIKJn5bY2A=";
      aarch64-darwin = "sha256-FGeDK4mDIy1OCY2RO4DrTOSBs73LA7rg8llgJSbeZrM=";
    }.${system} or throw "mado: unsupported system ${system}";
    stripRoot = false;
  };
```
