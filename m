From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: update to latest
Date: Wed, 28 Oct 2026 04:09:32 +0000
Message-ID: <577821.rc4396791866@nixpkgs.nixlore.dev>
In-Reply-To: <577821.patch.68ead6cf21c7@nixpkgs.nixlore.dev>
References: <577821@nixpkgs.nixlore.dev> <577821.patch.68ead6cf21c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577821#discussion_r4396791866
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
> @@ -4,24 +4,20 @@
> [...]
> -stdenvNoCC.mkDerivation rec {
> +let
>    pname = "isabelle-linter";
> -  version = "2025-2-1.0.0";
> +  version = "2025-2-1.1.0";
> +in
> +stdenvNoCC.mkDerivation {
> +  inherit pname version;

Hard NACK, the preferred approach to doing this is using:
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "isabelle-linter";
  version = "2025-2-1.1.0";
```
And then the later references to pname and version simply need to be prefixed with `finalAttrs.`
