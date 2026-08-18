From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 15:39:15 +0000
Message-ID: <553960.rc3805612913@nixpkgs.nixlore.dev>
In-Reply-To: <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3805612913
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +if
> +  !lib.elem ocaml.version [
> +    "5.4.1"
> +    "5.5.0"
> +  ]
> +then
> +  throw "ocaml-solo5 is not available for OCaml ${ocaml.version}"
> +else


```suggestion
assert lib.asserts.assertOneOf "ocaml-solo5's ocaml version" ocaml.version [ "5.4.1" "5.5.0" ];
```
