From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proftpd: patch regression with OpenSSH keys
Date: Tue, 10 Nov 2026 20:33:08 +0000
Message-ID: <585420.rc4530184425@nixpkgs.nixlore.dev>
In-Reply-To: <585420.patch.190c32f07a0c@nixpkgs.nixlore.dev>
References: <585420@nixpkgs.nixlore.dev> <585420.patch.190c32f07a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585420#discussion_r4530184425
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
> @@ -28,7 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-TdPdZHQt6H58s/MblgWs2Dd4r8dgL09cC3hk77nkkQM=";
>    };
>  
> -  patches = [ ./no-install-user.patch ];
> +  patches = [
> +    ./no-install-user.patch
> +    (fetchpatch {
> +      url = "https://github.com/proftpd/proftpd/commit/933abc9ae115ffc59e4b2a98495ec267bf341d23.diff?full_index=1";

nit: `?full_index=1` is only required with fetchpatch2
