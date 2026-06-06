From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorry: init at 3.1.1
Date: Sat, 06 Jun 2026 16:38:52 +0000
Message-ID: <528585.rc3367849431@nixpkgs.nixlore.dev>
In-Reply-To: <528585.patch.0a2291f1ce1f@nixpkgs.nixlore.dev>
References: <528585@nixpkgs.nixlore.dev> <528585.patch.0a2291f1ce1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528585#discussion_r3367849431
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorry/package.nix b/pkgs/by-name/lo/lorry/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gitMinimal
> +  ];
> +
> +  checkInputs = [
> +    sqlx-cli
> +  ];
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/lorry";

`versionCheckProgram` is set to that by default but also never run because `doInstallCheck` wasn't set to true
```suggestion
  doInstallCheck = true;
```
