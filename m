From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: build from source
Date: Thu, 27 Nov 2025 11:39:34 +0000
Message-ID: <465460.rc2568241084@nixpkgs.nixlore.dev>
In-Reply-To: <465460.patch.40829e80c6df@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev> <465460.patch.40829e80c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460#discussion_r2568241084
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
> @@ -1,6 +1,21 @@
> [...]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (common) version;
> +    src = "${common.src}/web";
> +    pname = "woodpecker-webui";
> +    fetcherVersion = 1;
> +    hash = nodeModulesHash;
> +  };

I'd rather we build `frontend` outside of the server's build, expose it as a passthru attribute, and copy the frontend files as part of e.g: `postPatch`.

Broadly:

```nix
let frontend = buildPnpmPackage { ... };
in
buildGoModule (finalAttrs: {
  postPatch = ''
    cp -r ${finalAttrs.frontend} web/node_modules
  '';

  passthru = { inherit frontend; };
})
```
