From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:14:27 +0000
Message-ID: <518105.rc4393631617@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393631617
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      url = "https://download.akeyless.io/Akeyless_Artifacts/Linux/CLI/akeyless";
> +      hash = "sha256-4KsH8YWPGhot3XyvVJFStRj5A8FYhpDEsnpgqU6JhIY=";
> +    };
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "akeyless";
> +  inherit version;

Use `finalAttrs`, so the version is defined once and used in the URL.

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "akeyless";
  version = "1.155.0";
```
