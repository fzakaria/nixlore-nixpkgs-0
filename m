From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Sat, 13 Dec 2025 16:37:31 +0000
Message-ID: <467150.rc2616402719@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.a3a919e22707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2616402719
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/default.nix b/pkgs/development/python-modules/saxonche/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    dist = "cp${pythonVersionNoDot}";
> +    platform = releases."${pythonVersionNoDot}-${system}".platform or (throw "unsupported system");
> +    hash = releases."${pythonVersionNoDot}-${system}".hash or (throw "unsupported system");
> +  };
> +
> +  dontBuild = true;
> +
> +  nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]);

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```
