From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emissary: init at 0.3.0
Date: Mon, 19 Jan 2026 11:02:56 +0000
Message-ID: <479114.rc2704281791@nixpkgs.nixlore.dev>
In-Reply-To: <479114.patch.acf5bf6b34d8@nixpkgs.nixlore.dev>
References: <479114@nixpkgs.nixlore.dev> <479114.patch.acf5bf6b34d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479114#discussion_r2704281791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "emissary";
> +  version = "v0.3.0";
> +  src = fetchFromGitHub {
> +    owner = "altonen";
> +    repo = finalAttrs.pname;
> +    tag = finalAttrs.version;

```suggestion
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "altonen";
    repo = finalAttrs.pname;
    tag = "v${finalAttrs.version};
```
