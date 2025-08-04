From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0, fix vm-support script
Date: Mon, 04 Aug 2025 18:10:41 +0000
Message-ID: <429110.rc2252251390@nixpkgs.nixlore.dev>
In-Reply-To: <429110.rc2245993378@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev> <429110.rc2245993378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110#discussion_r2252251390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -149,6 +164,16 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    wrapProgram "$out/bin/vm-support" \
> +      --prefix PATH ':' "${
> +        makeBinPath [
> +          iproute2
> +          pciutils # for lspci

Their ~bash~ shell code is such spaghetti and bad... Why would you want to throw stderr away and then default to that your disk is full.... :notlikethis:

> "$@" > "$OUTPUT_DIR$outFileRelPath" 2>/dev/null
