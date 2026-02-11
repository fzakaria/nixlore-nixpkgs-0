From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.15.4
Date: Wed, 11 Feb 2026 11:53:39 +0000
Message-ID: <477863.rc2792865169@nixpkgs.nixlore.dev>
In-Reply-To: <477863.patch.be0dc0ee0436@nixpkgs.nixlore.dev>
References: <477863@nixpkgs.nixlore.dev> <477863.patch.be0dc0ee0436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477863#discussion_r2792865169
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # Remove dependencies from package-lock.json
> +    jq '
> +      del(.packages."node_modules/embedpdf-snippet") |
> +      del(.packages."node_modules/xlsx") |
> +      del(.packages."".dependencies."embedpdf-snippet") |
> +      del(.packages."".dependencies."xlsx")
> +    ' package-lock.json > package-lock.json.tmp && mv package-lock.json.tmp package-lock.json
> +  '';

I think what happens is `nativeBuildInputs = [ jq ]` provides the executable to the main derivation but the `postPatch` phase runs in another derivation (`bentopdf-1.15.4-npm-deps`).

I am not sure if there is a way to provide a list of executable to this `*-npm-deps` derivation, but hard-coding the path like this should fix the problem:
```suggestion
  postPatch = ''
    # Remove dependencies from package.json that are provided as local files
    ${lib.getExe jq} 'del(.dependencies."embedpdf-snippet") | del(.dependencies."xlsx")' package.json > package.json.tmp && mv package.json.tmp package.json

    # Remove dependencies from package-lock.json
    ${lib.getExe jq} '
      del(.packages."node_modules/embedpdf-snippet") |
      del(.packages."node_modules/xlsx") |
      del(.packages."".dependencies."embedpdf-snippet") |
      del(.packages."".dependencies."xlsx")
    ' package-lock.json > package-lock.json.tmp && mv package-lock.json.tmp package-lock.json
  '';
```
