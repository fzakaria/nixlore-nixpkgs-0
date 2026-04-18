From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Sat, 18 Apr 2026 22:23:21 +0000
Message-ID: <499230.rc3105928328@nixpkgs.nixlore.dev>
In-Reply-To: <499230.patch.e6aab575a608@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.patch.e6aab575a608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3105928328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdudaemon/package.nix b/pkgs/by-name/pd/pdudaemon/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      emantor
> +    ];
> +    mainProgram = "pdudaemon";
> +  };
> +
> +  passthru.tests = {
> +    functionality-in-module = nixosTests.pdudaemon;
> +  };

```suggestion
  passthru.tests = {
    inherit (nixosTests) pdudaemon;
  };

  meta = {
    changelog = "https://github.com/pdudaemon/pdudaemon/releases/tag/${finalAttrs.src.tag}";
    description = "Python Daemon for controlling/sequentially executing commands to PDUs (Power Distribution Units)";
    homepage = "https://github.com/pdudaemon/pdudaemon";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [
      aiyion
      emantor
    ];
    mainProgram = "pdudaemon";
  };
```
