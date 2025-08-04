From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 15:19:49 +0000
Message-ID: <428283.rc2251818372@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2251818372
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,98 +1,82 @@
> [...]
>    };
>  
>    electron = electron_36;
>  in
> -buildNpmPackage {
> -  inherit pname version;
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version src;

```suggestion
  pname = "feishin";
  version = "0.19.0";
  src = fetchFromGitHub {
    owner = "jeffvli";
    repo = "feishin";
    rev = "v${finalAttrs.version}";
    hash = "sha256-2Jry/wulzkS1P4tughDlH5klqNngPNmFuC5Nqe9sakM=";
  };
```

I don't think it makes sense to keep `pname`, `version`, and `src` inside a `let ... in` if they are later accessed via `finalAttrs`
