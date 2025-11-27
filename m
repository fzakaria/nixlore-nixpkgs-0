From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:18:58 +0000
Message-ID: <465708.rc2569819103@nixpkgs.nixlore.dev>
In-Reply-To: <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569819103
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonImportsCheck = [ "htpy" ];
> +
> +  meta = with lib; {
> +    description = "Generate HTML in Python without a template language";
> +    license = licenses.mit;
> +    homepage = "https://htpy.dev";
> +    maintainers = with maintainers; [ dunderrrrrr ];
> +  };

```suggestion
  meta = {
    description = "Generate HTML in Python without a template language";
    license = lib.licenses.mit;
    homepage = "https://htpy.dev";
    maintainers = with lib.maintainers; [ dunderrrrrr ];
  };
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
