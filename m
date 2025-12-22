From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toktop: init at 0.1.4
Date: Mon, 22 Dec 2025 23:04:30 +0000
Message-ID: <473438.rc2641479376@nixpkgs.nixlore.dev>
In-Reply-To: <473438.r3606029337@nixpkgs.nixlore.dev>
References: <473438@nixpkgs.nixlore.dev> <473438.r3606029337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473438#discussion_r2641479376
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toktop/default.nix b/pkgs/by-name/to/toktop/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +pkgs.rustPlatform.buildRustPackage {
> +  pname = "toktop";
> +  version = "0.1.4";
> +  src = pkgs.fetchFromGitHub {
> +    owner = "htin1";
> +    hash = "sha256-7XeBDvGZDiw4syOrO13Lg9JfdgAciY0s56RYQC/aX9I=";
> +    repo = "toktop";
> +    rev = "acb4ce23ec0ba86bafda049ace6267bfb410e5c1";

Lets use the release tag directly
```suggestion
    tag = "v${finalAttrs.version}";
```
This require setting `finalAttrs`:

```
rustPlatform.buildRustPackage (finalAttrs: {
  src = fetchFromGitHub {
    owner = "htin1";
    repo = "toktop";
    tag = "v${finalAttrs.version}";
    hash = "...";
  };
  # ...
})
```
