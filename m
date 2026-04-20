From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Mon, 20 Apr 2026 00:11:21 +0000
Message-ID: <458540.rc3107736503@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r3107736503
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmirage/package.nix b/pkgs/by-name/li/libmirage/package.nix
> @@ -16,23 +15,18 @@
> [...]
> -  inherit pname version src;
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libmirage";
> +  version = "3.2.10";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/cdemu/libmirage-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-+T5Gu3VcprCkSJcq/kTySRnNI7nc+GbRtctLkzPhgK4=";

```suggestion
  version = "3.3.1";

  src = fetchurl {
    url = "mirror://sourceforge/cdemu/libmirage-${finalAttrs.version}.tar.xz";
    hash = "sha256-mstOGdmKJXRUrQA5F1DZGqVuY+f25Q5ZpdOXPx4MZRI=";
```
