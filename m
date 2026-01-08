From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship-jj: init at 0.7.0
Date: Thu, 08 Jan 2026 11:52:51 +0000
Message-ID: <466889.rc2672056151@nixpkgs.nixlore.dev>
In-Reply-To: <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
References: <466889@nixpkgs.nixlore.dev> <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466889#discussion_r2672056151
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description = "Starship plugin for jj";
> +    homepage = "https://gitlab.com/lanastara_foss/starship-jj";
> +    maintainers = with maintainers; [
> +      nemith
> +    ];
> +    license = licenses.mit;
> +  };

```suggestion
  meta = {
    description = "Starship plugin for jj";
    homepage = "https://gitlab.com/lanastara_foss/starship-jj";
    changelog = "https://gitlab.com/lanastara_foss/starship-jj/-/blob/${finalAttrs.version}/CHANGELOG.md";
    maintainers = with lib.maintainers; [
      nemith
    ];
    license = lib.licenses.mit;
    mainProgram = "starship-jj";
  };
```
1. `with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary
2. a bit too few attrs:
    - the only executable must be set as `mainProgram`
    - changelog is nice to have (gets linked by the update bot in the PR message)

[^1]: `with` before small scopes, like lists, is fine
