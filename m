From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonzo: 0.3.0 -> 0.4.2
Date: Wed, 03 Jun 2026 17:33:43 +0000
Message-ID: <523567.rc3350618018@nixpkgs.nixlore.dev>
In-Reply-To: <523567.patch.513b18602ee0@nixpkgs.nixlore.dev>
References: <523567@nixpkgs.nixlore.dev> <523567.patch.513b18602ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523567#discussion_r3350618018
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
> @@ -1,34 +1,68 @@
> [...]
> +    sourceRoot = "${src.name}/web";
> +    npmDepsHash = "sha256-eRI5m1Bz1tcA5CYsLbe2K21EXO3ycRKcAngNm2jIvc0=";
> +
> +    installPhase = ''
> +      mkdir -p $out/share
> +      mv dist $out/share/
> +    '';
> +  };

```suggestion
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share
      mv dist $out/share/
      runHook postInstall
    '';
  };
```
