From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 15:54:16 +0000
Message-ID: <553960.rc3805733415@nixpkgs.nixlore.dev>
In-Reply-To: <553960.rc3805687657@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.rc3805687657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3805733415
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    '';
> +
> +    passthru = {
> +      inherit target;
> +
> +      tests.example = buildDunePackage {
> +        pname = "ocaml-solo5-example";
> +        inherit (finalAttrs.finalPackage) version src;

final attrs refer to the fixedpoint attrset values not the actual derivation

see https://github.com/NixOS/nixpkgs/blob/c15db32a7086e285a846f238a2ea374cfdf2abb2/pkgs/README.md?plain=1#L789

edit: my bad, misunderstood the question, im doing this to make sure override results gets passed into the example source/version

edit again: your right lmao should just be finalAttrs
