From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_2_0: init at 2.0.0
Date: Tue, 21 Jul 2026 15:48:17 +0000
Message-ID: <512753.rc3623590991@nixpkgs.nixlore.dev>
In-Reply-To: <512753.patch.0d56703d1e63@nixpkgs.nixlore.dev>
References: <512753@nixpkgs.nixlore.dev> <512753.patch.0d56703d1e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512753#discussion_r3623590991
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -82,6 +82,19 @@ rec {
> [...]
> +    hash = "sha256-5rCAcOXWQ6g2iK1d5wy/a/DZQC2xwwdpI1SscDX98C8=";
> +    vendorHash = "sha256-3/H7QgVOHtaUs6BOF7ATVgrA0cfNBbm940Axrvq2bKU=";
> +    license = lib.licenses.bsl11;
> +    passthru.tests.nomad = nixosTests.nomad;
> +    preCheck = ''
> +      export PATH="$PATH:$NIX_BUILD_TOP/go/bin"
> +    '';
> +    __structuredAttrs = true;

You could also set __structuredAttrs in the generic builder
