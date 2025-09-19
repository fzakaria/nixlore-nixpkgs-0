From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coq-lsp: init at 0.2.3+8.17
Date: Fri, 19 Sep 2025 09:22:01 +0000
Message-ID: <444262.rc2362292110@nixpkgs.nixlore.dev>
In-Reply-To: <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev> <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262#discussion_r2362292110
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    dune install -p ${pname} --prefix=$out --libdir $OCAMLFIND_DESTDIR
> +    wrapProgram $out/bin/coq-lsp --prefix OCAMLPATH : $OCAMLPATH --prefix PATH : ${lib.makeBinPath [ coq_8_20 ]}
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
