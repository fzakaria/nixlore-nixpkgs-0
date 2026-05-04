From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build with shiboken 6.11
Date: Mon, 04 May 2026 18:24:38 +0000
Message-ID: <516154.rc3183604476@nixpkgs.nixlore.dev>
In-Reply-To: <516154.patch.8545e0c21332@nixpkgs.nixlore.dev>
References: <516154@nixpkgs.nixlore.dev> <516154.patch.8545e0c21332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516154#discussion_r3183604476
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -35,6 +35,14 @@ let
>        fetchSubmodules = true;
>      };
>  
> +    patches = [
> +      (fetchpatch2 {
> +        name = "fix-shiboken6-type-index-case.patch";
> +        url = "https://github.com/rizinorg/cutter/commit/e945967984bc4f3f6127136b2cd170df24fbfaf3.patch?full_index=1";

Nit: Should we fetch https://github.com/rizinorg/cutter/commit/07fea9c772dc573588dc2e5771f0740ee1883738 instead so that we don't have to rely on GitHub not garbage-collecting https://github.com/rizinorg/cutter/commit/e945967984bc4f3f6127136b2cd170df24fbfaf3? (The corresponding PR was squash-merged.)
