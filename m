From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 09:01:12 +0000
Message-ID: <473065.rc2639149440@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2639149440
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation {
>      substituteInPlace CMakeLists.txt \
>        --replace "find_package(Python COMPONENTS Interpreter)" "" \
>        --replace "if(Python_FOUND AND LIT_EXECUTABLE" "if(LIT_EXECUTABLE" \
> -      --replace "COMMAND \''\${Python_EXECUTABLE} \''\${LIT_EXECUTABLE}" "COMMAND \''\${LIT_EXECUTABLE}"
> +      --replace "COMMAND ''\${Python_EXECUTABLE} ''\${LIT_EXECUTABLE}" "COMMAND ''\${LIT_EXECUTABLE}"

removed the wrong backslash; the warning is about the second one

```suggestion
      --replace "COMMAND \''${Python_EXECUTABLE} \''${LIT_EXECUTABLE}" "COMMAND \''${LIT_EXECUTABLE}"
```
