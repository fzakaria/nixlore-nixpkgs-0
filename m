From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Mon, 26 Oct 2026 17:27:24 +0000
Message-ID: <579299.rc4380370572@nixpkgs.nixlore.dev>
In-Reply-To: <579299.rc4380062361@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.rc4380062361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4380370572
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -73,6 +75,12 @@ stdenv.mkDerivation rec {
>      cmake --install . --component fw-npu
>    '';
>  
> +  postFixup = ''
> +    for binary in "$validation"/bin/*; do
> +      wrapProgram "$binary" --prefix LD_LIBRARY_PATH : "$out/lib"

> dlopen() is called from libze_loader.so, whose own RUNPATH and selects the system driver.

Hmm, this seems like a problem

> These are just validation binaries, create a wrapper should be fine, IMO.

For these binaries sure, but any program that links against the npu driver would run into the same issue, right?
