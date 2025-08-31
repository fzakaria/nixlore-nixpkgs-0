From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Sun, 31 Aug 2025 15:11:50 +0000
Message-ID: <426432.rc2312508773@nixpkgs.nixlore.dev>
In-Reply-To: <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev> <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#discussion_r2312508773
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    cd -
> +    # Copy htmx dependency from node modules
> +    cd ./server/web/static
> +    mkdir -p ./js
> +    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.js ./js/htmx.js
> +    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.min.js ./js/htmx.min.js
> +    cd -
> +  '';

```suggestion
  postPatch =
  # Generate templates
  ''
    pushd ./server/web/templates
    ${templFoks}/bin/templ generate
    popd
  ''
  # Generate tailwind
  + ''
    pushd ./server/web/frontend
    mkdir -p ../static/css
    ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.min.css --minify
    ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.css
    ${lib.getExe uglify-js} -c < ../static/js/foks.js > ../static/js/foks.min.js
    popd
  ''
  # Copy htmx dependency from node modules
  + ''
    pushd ./server/web/static
    mkdir -p ./js
    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.js ./js/htmx.js
    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.min.js ./js/htmx.min.js
    popd
  '';
```
Nits (non-blocking).
`lib.getExe` is preferred from hardcoding `/bin/foo`. Also, prefer leaving comments outside of nix strings, so that they can be changed without triggering any rebuild.
