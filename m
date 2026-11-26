From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: add test that runs Blender's own test suite, build from source repo
Date: Thu, 26 Nov 2026 07:07:01 +0000
Message-ID: <584269.rc4704923611@nixpkgs.nixlore.dev>
In-Reply-To: <584269.patch.227167525a28@nixpkgs.nixlore.dev>
References: <584269@nixpkgs.nixlore.dev> <584269.patch.227167525a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584269#discussion_r4704923611
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -424,35 +430,83 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> +              set_tests_properties(geo_node_mesh_uv_unwrap PROPERTIES WILL_FAIL TRUE)
> +              set_tests_properties(imbuf_save PROPERTIES WILL_FAIL TRUE)
> +              set_tests_properties(script_bundled_modules PROPERTIES WILL_FAIL TRUE)
> +            EOF
> +          '';
> +
> +        dontBuild = true;
> +        installPhase = "touch $out";

Missing phase hooks
