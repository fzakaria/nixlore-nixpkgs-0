From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cormorant: init at 4.002
Date: Sun, 17 Aug 2025 01:48:31 +0000
Message-ID: <434347.rc2280677190@nixpkgs.nixlore.dev>
In-Reply-To: <434347.patch.57f5d6aed97a@nixpkgs.nixlore.dev>
References: <434347@nixpkgs.nixlore.dev> <434347.patch.57f5d6aed97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434347#discussion_r2280677190
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cormorant/package.nix b/pkgs/by-name/co/cormorant/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "4.002";
> +
> +  src = fetchFromGitHub {
> +    owner = "CatharsisFonts";
> +    repo = "Cormorant";
> +    tag = "v${version}";
> +    hash = "sha256-vYn6MV+P+YVH329NM9tfAsNG8bsgGTJtDLOgnNYRMFk=";
> +  };

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "cormorant";
  version = "4.002";

  src = fetchFromGitHub {
    owner = "CatharsisFonts";
    repo = "Cormorant";
    tag = "v${finalAttrs.version}";
    hash = "sha256-vYn6MV+P+YVH329NM9tfAsNG8bsgGTJtDLOgnNYRMFk=";
  };
```
