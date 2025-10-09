From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libad9361: fix build for cmake 4
Date: Thu, 09 Oct 2025 21:41:08 +0000
Message-ID: <450307.rc2418019975@nixpkgs.nixlore.dev>
In-Reply-To: <450307.patch.b2feb680af4f@nixpkgs.nixlore.dev>
References: <450307@nixpkgs.nixlore.dev> <450307.patch.b2feb680af4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450307#discussion_r2418019975
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libad9361/package.nix b/pkgs/by-name/li/libad9361/package.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libiio ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/analogdevicesinc/libad9361-iio/pull/133/commits/81e91e78c8736f20efedf28de12820b5750735f4.patch";

Currently, the policy says that commits in PR should be vendored in Nixpkgs as GitHub might GC them. So could you please either do that or we use the other PR.
