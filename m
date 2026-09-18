From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Fri, 18 Sep 2026 02:42:54 +0000
Message-ID: <564332.rc4043372166@nixpkgs.nixlore.dev>
In-Reply-To: <564332.patch.e3b7b8bfc0af@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev> <564332.patch.e3b7b8bfc0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332#discussion_r4043372166
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -429,6 +429,9 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>  
>      ./fix-unpack-collabora.patch
> +  ]
> +  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionAtLeast "26.8.999" version) [

How about this:

```suggestion
  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionOlder version "26.9") [
```
