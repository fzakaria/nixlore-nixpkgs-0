From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accurse: init at 0.1.0-unstable-2025-02-16
Date: Tue, 19 May 2026 14:38:13 +0000
Message-ID: <521933.rc3267159350@nixpkgs.nixlore.dev>
In-Reply-To: <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
References: <521933@nixpkgs.nixlore.dev> <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521933#discussion_r3267159350
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accurse/package.nix b/pkgs/by-name/ac/accurse/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "Atomsky's cursor package";
> +    homepage = "https://github.com/ATM-Jahid/accurse";
> +    license = licenses.agpl3Only;
> +    mainProgram = "accurse";
> +    maintainers = with maintainers; [ ];
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
  meta = {
    description = "Atomsky's cursor package";
    homepage = "https://github.com/ATM-Jahid/accurse";
    license = lib.licenses.agpl3Only;
    mainProgram = "accurse";
    maintainers = with lib.maintainers; [ ];
    platforms = lib.platforms.unix;
  };
}
```
1. `with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary
2. you can't add orphaned packages, they need a maintainer. add yourself (most preferably) and/or other willing people (optionally) in a separate commit (within _this_ PR!) that _precedes_ the package init one

[^1]: `with` before small scopes, like lists, is fine
