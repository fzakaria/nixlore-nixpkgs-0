From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Sun, 24 Aug 2025 02:42:23 +0000
Message-ID: <434721.rc2296449464@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2296449464
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -18,18 +18,55 @@ let
> [...]
> -    echo "${oo.rev}" > "$oo_dir/.commit"
> +    ${
> +      if oo ? "version" then
> +        ''
> +          # New method for v7+ versions
> +          mkdir -p "$oo_dir"
> +          cd "$oo_dir"
> +          unzip ${onlyoffice_newfetch oo.version oo.hash}

So I don't see that in the cryptpad install script, but with this we end up with this path:
```
./www/common/onlyoffice/dist/v8/sdkjs/common/serviceworker/document_editor_service_worker.js
```
and after fixing the tests I see a 404 error for this path:
```
vm-test-run-cryptpad> machine # [   17.796145] cryptpad[653]: ["INFO","2025-08-24T02:38:13.244Z","HTTP_404","/common/onlyoffice/dist/v8/document_editor_service_worker.js"]
```
(so same path without `sdkjs/common/serviceworker`)

I think this will need manual testing (or perhaps adding a case to selenium?) and fixing that path too :/
