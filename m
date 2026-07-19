From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aeroflare: init at 1.11.0
Date: Sun, 19 Jul 2026 18:28:00 +0000
Message-ID: <543567.rc3611111896@nixpkgs.nixlore.dev>
In-Reply-To: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev> <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567#discussion_r3611111896
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  passthru.tests.version = pkgs.runCommand "aeroflare-version" { } ''
> +    ${finalAttrs.finalPackage}/bin/aeroflare version \
> +      | grep "^aeroflare version ${finalAttrs.version}$"
> +    touch "$out"
> +  '';
> +
> +  meta = with lib; {
> +    description = "The OCI-based Nix-Binary-Cache written in Go";

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes.

```suggestion
    description = "OCI-based Nix-Binary-Cache written in Go";
```
