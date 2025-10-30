From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haraka: init at 3.1.1
Date: Thu, 30 Oct 2025 17:59:44 +0000
Message-ID: <457035.rc2479028683@nixpkgs.nixlore.dev>
In-Reply-To: <457035.patch.877acc8cb6e5@nixpkgs.nixlore.dev>
References: <457035@nixpkgs.nixlore.dev> <457035.patch.877acc8cb6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457035#discussion_r2479028683
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haraka/package.nix b/pkgs/by-name/ha/haraka/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Fast, highly extensible, and event driven SMTP server";
> +    homepage = "https://haraka.github.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kiara ];
> +  };

```suggestion
  meta = {
    description = "Fast, highly extensible, and event driven SMTP server";
    homepage = "https://haraka.github.io/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ kiara ];
  };
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
