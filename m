From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 08:26:53 +0000
Message-ID: <546633.rc3702384017@nixpkgs.nixlore.dev>
In-Reply-To: <546633.patch.8933f835fecf@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.patch.8933f835fecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702384017
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "Utilities for the EMerge software suite";
> +    homepage = "https://github.com/FennisRobert/emsutil";
> +    license = with lib.licenses; [
> +      cc0 # src/emsutil/lib.py
> +      unfree # FIXME: https://github.com/FennisRobert/emsutil/issues/1
> +    ];

```suggestion
    license = with lib.licenses; AND [
      cc0 # src/emsutil/lib.py
      unfree # FIXME: https://github.com/FennisRobert/emsutil/issues/1
    ];
```
Use `lib.licenses.AND` to make it clear that both license terms need to be followed, and that it isn't an either or case.
