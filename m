From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 21 Dec 2025 09:01:01 +0000
Message-ID: <459756.rc2637691540@nixpkgs.nixlore.dev>
In-Reply-To: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2637691540
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    homepage = "https://github.com/ndavd/agevault";
> +    changelog = "https://github.com/ndavd/agevault/releases/tag/v${version}";
> +    maintainers = with maintainers; [ srghma ];
> +    mainProgram = "agevault";
> +    description = "Directory encryption tool using age file encryption";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
  meta = {
    homepage = "https://github.com/ndavd/agevault";
    changelog = "https://github.com/ndavd/agevault/releases/tag/v${finalAttrs.version}";
    maintainers = with lib.maintainers; [ srghma ];
    mainProgram = "agevault";
    description = "Directory encryption tool using age file encryption";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
```
