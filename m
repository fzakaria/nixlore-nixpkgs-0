From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 10:50:02 +0000
Message-ID: <473065.rc2646858099@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2646858099
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation {
>      substituteInPlace CMakeLists.txt \
>        --replace "find_package(Python COMPONENTS Interpreter)" "" \
>        --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
> -      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
> +      --replace "COMMAND \''${Python_EXECUTABLE} \''${LIT_EXECUTABLE}" "COMMAND \''${LIT_EXECUTABLE}"

This looks suspicious, as i think it actually was being replaced; needs a look by the maintainer
