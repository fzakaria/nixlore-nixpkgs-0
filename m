From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Thu, 28 May 2026 09:21:04 +0000
Message-ID: <524799.rc3316683490@nixpkgs.nixlore.dev>
In-Reply-To: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3316683490
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    glib-networking
> +    openssl
> +    webkitgtk_4_1
> +  ];
> +
> +  cargoRoot = "app/src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +

```suggestion
doCheck = true;

nativeChecInputs = [ versionCheckHook ];

passthru.updateScript = nix-update-script { };
```
Auto updating and some checks would be nice.

This checks just compares finalAttrs.version and the output of yourProgram --version.

Just don't forget adding versionCheckHook and nix-update-script as an input.
