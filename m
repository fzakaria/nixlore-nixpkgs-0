From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamingjson: init at 0.0.5
Date: Sat, 08 Nov 2025 17:33:38 +0000
Message-ID: <459699.rc2507035111@nixpkgs.nixlore.dev>
In-Reply-To: <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
References: <459699@nixpkgs.nixlore.dev> <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459699#discussion_r2507035111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [ "streamingjson" ];
> +
> +  meta = with lib; {
> +    description = "Streamlined, user-friendly JSON streaming preprocessor";
> +    homepage = "https://pypi.org/project/streamingjson/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ethanthoma ];
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
  meta = {
    description = "Streamlined, user-friendly JSON streaming preprocessor";
    homepage = "https://pypi.org/project/streamingjson/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ethanthoma ];
  };
```
