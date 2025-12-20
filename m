From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtach: fix build with gcc 15
Date: Sat, 20 Dec 2025 14:46:33 +0000
Message-ID: <472636.rc2637153753@nixpkgs.nixlore.dev>
In-Reply-To: <472636.patch.97de7351eba6@nixpkgs.nixlore.dev>
References: <472636@nixpkgs.nixlore.dev> <472636.patch.97de7351eba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472636#discussion_r2637153753
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtach/package.nix b/pkgs/by-name/dt/dtach/package.nix
> @@ -13,6 +14,13 @@ stdenv.mkDerivation rec {
>      sha256 = "1wwj2hlngi8qn2pisvhyfxxs8gyqjlgrrv5lz91w8ly54dlzvs9j";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/crigler/dtach/commit/6d80909a8c0fd19717010a3c76fec560f988ca48.patch";

When using `fetchpatch2` please use `https://github.com/crigler/dtach/commit/6d80909a8c0fd19717010a3c76fec560f988ca48.patch?full_index=1` (with the param). Or use `fetchpatch` where this is not required (as this patch doesn't contain file renames).
