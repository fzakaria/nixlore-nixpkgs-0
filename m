From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Tue, 16 Sep 2025 14:59:20 +0000
Message-ID: <443375.rc2352804904@nixpkgs.nixlore.dev>
In-Reply-To: <443375.patch.2b9bb8c6898a@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev> <443375.patch.2b9bb8c6898a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#discussion_r2352804904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -209,8 +218,8 @@ rustPlatform.buildRustPackage {
>  
>    postInstall = ''
>      PREFIX=$out make install
> -    ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
> -    ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
> +    ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
> +    ${lib.optionalString (!enableStatic) "rm -f $out/lib/*.a"}

Do the files not exist? If so we should rather adjust the condition if possible or is that not possible?
