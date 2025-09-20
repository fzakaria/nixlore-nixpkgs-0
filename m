From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Sat, 20 Sep 2025 16:10:05 +0000
Message-ID: <444257.rc2365697245@nixpkgs.nixlore.dev>
In-Reply-To: <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2365697245
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  coqPath = lib.makeSearchPath "user-contrib" (
> +    map (x: "${x}/lib/coq/${coq.coq-version}") allPackages
> +  );
> +
> +  ocamlPath = lib.makeSearchPath "site-lib" (
> +    map (x: "${x}/lib/ocaml/${coq.ocaml.version}") ([ coq.ocamlPackages.findlib ] ++ allPackages)
> +  );

```suggestion
  ocamlPath = lib.makeSearchPath "/lib/ocaml/${coq.ocaml.version}/site-lib" ([ coq.ocamlPackages.findlib ] ++ allPackages)
  );
```
