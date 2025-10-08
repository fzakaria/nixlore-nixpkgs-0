From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsignal-protocol-c: fix build with cmake 4
Date: Wed, 08 Oct 2025 13:30:03 +0000
Message-ID: <449924.rc2413871906@nixpkgs.nixlore.dev>
In-Reply-To: <449924.patch.62083ec64d0e@nixpkgs.nixlore.dev>
References: <449924@nixpkgs.nixlore.dev> <449924.patch.62083ec64d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449924#discussion_r2413871906
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-protocol-c/package.nix b/pkgs/by-name/li/libsignal-protocol-c/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ openssl ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

```suggestion
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
```
3.5 will be deprecated soon.
