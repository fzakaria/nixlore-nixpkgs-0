From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.grimp: init at 3.12; import-linter: init at 2.5.2; maintainers: add sloschert
Date: Sun, 26 Oct 2025 21:16:53 +0000
Message-ID: <455958.rc2464114742@nixpkgs.nixlore.dev>
In-Reply-To: <455958.patch.1e5569bed071@nixpkgs.nixlore.dev>
References: <455958@nixpkgs.nixlore.dev> <455958.patch.1e5569bed071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455958#discussion_r2464114742
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/import-linter/package.nix b/pkgs/by-name/im/import-linter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "Enforces rules for the imports within and between Python packages";
> +    homepage = "https://github.com/seddonym/import-linter/";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ sloschert ];
> +    mainProgram = "lint-imports";
> +  };
> +

and the final nitpick
```suggestion
  meta = {
    description = "Enforces rules for the imports within and between Python packages";
    homepage = "https://github.com/seddonym/import-linter/";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ sloschert ];
    mainProgram = "lint-imports";
  };
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
