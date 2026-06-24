From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Wed, 24 Jun 2026 20:46:38 +0000
Message-ID: <519085.rc3470185024@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3470185024
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -602,8 +602,14 @@ rec {
> [...]
> +    output:
> +    let
> +      getOutput' = lib.getOutput output;
> +    in
> +    subDir: pkgs:
> +    concatStringsSep ":" (
> +      concatMap (path: if path != null then [ (getOutput' path + "/" + subDir) ] else [ ]) pkgs
> +    );

Nit: Could be adjusted in the same way as `makeSearchPath`.
