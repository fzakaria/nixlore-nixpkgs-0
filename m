From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcp: fix build with cmake4
Date: Sun, 26 Oct 2025 00:36:00 +0000
Message-ID: <454250.rc2463140308@nixpkgs.nixlore.dev>
In-Reply-To: <454250.patch.d7e922a9b10a@nixpkgs.nixlore.dev>
References: <454250@nixpkgs.nixlore.dev> <454250.patch.d7e922a9b10a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454250#discussion_r2463140308
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcp/package.nix b/pkgs/by-name/kc/kcp/package.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

Can you directly apply this commit as a patch? https://github.com/skywind3000/kcp/commit/fbf73d19a1589acef6b27a04003e074d378fddc6
