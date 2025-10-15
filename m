From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Packaged sglauncher from SGDE
Date: Wed, 15 Oct 2025 15:20:16 +0000
Message-ID: <452256.rc2432996840@nixpkgs.nixlore.dev>
In-Reply-To: <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev> <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256#discussion_r2432996840
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "sglauncher";
> +  version = "1.0";
> +  src = fetchgit {
> +    url = "https://codeberg.org/ItsZariep/SGLauncher";
> +    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
> +  };

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "sg-launcher";
  version = "1.1";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "ItsZariep";
    repo = "SGLauncher";
    rev = finalAttrs.version;
    hash = "sha256-zIhutvtNA0UJ8+nMWv2t6hMpO9wkYI2sjSNT78ggn58=";
  };
```
1. Why don't use the latest version (1.1)?
2. Replace `fetchgit` with `fetchFromGitea`
3. Use `finalAttrs` pattern: `stdenv.mkDerivation (finalAttrs: { ... })`
