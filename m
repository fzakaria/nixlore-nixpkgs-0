From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:18:36 +0000
Message-ID: <504934.rc3068667549@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068667549
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +        fully compatible with Office Open XML formats: .docx, .xlsx, .pptx and enabling collaborative editing in real time.
> +      '';
> +      homepage = "https://github.com/Euro-Office/DocumentServer";
> +      license = lib.licenses.agpl3Only;
> +      platforms = [
> +        "x86_64-linux"
> +        "aarch64-linux"
> +      ];

```suggestion
      platforms = lib.platforms.linux;
```

Any reason this doesn't work on other platforms? Also, I don't see any dependencies on linux-only programs. This can probably be changed to


```suggestion
      platforms = lib.platforms.all;
```
