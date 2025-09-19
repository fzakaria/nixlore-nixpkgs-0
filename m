From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 19 Sep 2025 22:27:07 +0000
Message-ID: <444257.rc2364676037@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2363513882@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2363513882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2364676037
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,70 @@
> [...]
> +  postBuild = ''
> +    mkdir -p $out/bin
> +
> +    for binary in ${coq}/bin/*; do
> +      if [ -f "$binary" ] && [ -x "$binary" ]; then
> +        makeWrapper "$binary" "$out/bin/$(basename "$binary")" \
> +          --set ${pathEnvVar} "${coqPath}" \
> +          --set OCAMLPATH "${ocamlPath}"

Done
