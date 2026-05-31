From: "PierreBorine" <PierreBorine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cool-retro-term: 1.2.0 -> 2.0.0-beta1
Date: Sun, 31 May 2026 15:31:24 +0000
Message-ID: <501506.rc3330468244@nixpkgs.nixlore.dev>
In-Reply-To: <501506.patch.bb5bab0c4f3e@nixpkgs.nixlore.dev>
References: <501506@nixpkgs.nixlore.dev> <501506.patch.bb5bab0c4f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501506#discussion_r3330468244
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cool-retro-term/package.nix b/pkgs/by-name/co/cool-retro-term/package.nix
> @@ -1,41 +1,48 @@
> [...]
> -    repo = "cool-retro-term";
> -    tag = finalAttrs.version;
> -    hash = "sha256-PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
> +  src = fetchgit {
> +    url = "https://github.com/Swordfish90/cool-retro-term";
> +    rev = "4c11f0800ba0ad3d32dd76179b58cf9ea1def412";
> +    fetchSubmodules = true;
> +    hash = "sha256-zr/10rBRJ40EmX1wTB9QZuQAljPHoWCDPiS2/6GVfVs=";

Hello, just passing by and I was curious: is this really better than writing the following ?
```nix
src = fetchFromGitHub {
  owner = "Swordfish90";
  repo = "cool-retro-term";
  tag = finalAttrs.version;
  fetchSubmodules = true;
  hash = "sha256-zr/10rBRJ40EmX1wTB9QZuQAljPHoWCDPiS2/6GVfVs=";
};
```
