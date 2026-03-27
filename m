From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: init at 0.3.7
Date: Fri, 27 Mar 2026 14:14:58 +0000
Message-ID: <485345.rc3001261079@nixpkgs.nixlore.dev>
In-Reply-To: <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev> <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345#discussion_r3001261079
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    postBuild = ''
> +      pnpm build
> +    '';
> +
> +    installPhase = ''
> +      cp -r dist $out
> +    '';

Add pre/post hooks.

```suggestion
    installPhase = ''
      runHook preInstall

      cp -r dist $out

      runHook postInstall
    '';
```
