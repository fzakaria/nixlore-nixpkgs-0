From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:38:42 +0000
Message-ID: <573885.rc4274797397@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.2d2884a4f059@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.2d2884a4f059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274797397
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
> @@ -8,6 +8,8 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "rocm-bandwidth-test";
> +  # Kept at 6.3.3: rocm_bandwidth_test has no ROCm 10.x tag (newest upstream is
> +  # rocm-7.2.4). Standalone diagnostic utility; updating it is a separate change.

Half correct. Package is not receiving updates in nixpkgs as upstream is EOL. It was removed in 7.14 https://rocm.docs.amd.com/projects/rocm_bandwidth_test/en/latest/index.html. This can be safely deleted in the context of any version upgrade beyond that.
