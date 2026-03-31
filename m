From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: fix build on darwin
Date: Tue, 31 Mar 2026 00:01:25 +0000
Message-ID: <502919.rc3012757772@nixpkgs.nixlore.dev>
In-Reply-To: <502919.patch.eecf67149013@nixpkgs.nixlore.dev>
References: <502919@nixpkgs.nixlore.dev> <502919.patch.eecf67149013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502919#discussion_r3012757772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squashfsTools/package.nix b/pkgs/by-name/sq/squashfsTools/package.nix
> @@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-rQ69sXvi6wY8yRyuQzcJZ6MvVGBbIw7vG+kYVHvfQQ8=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```
linux users should notice, too whne the patch no longer applies
