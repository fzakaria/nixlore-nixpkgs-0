From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 07:40:03 +0000
Message-ID: <546633.rc3702113449@nixpkgs.nixlore.dev>
In-Reply-To: <546633.patch.88d88d6c4c84@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.patch.88d88d6c4c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702113449
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  meta = {
> +    description = "Electromagnetic field computation program";
> +    homepage = "https://github.com/FennisRobert/EMerge";
> +    license = with lib.licenses; [
> +      cc0 # lib.py
> +      gpl2Plus # Gmsh-derived components
> +    ];

```suggestion
    license = lib.licenses.gpl2Plus;
```
Investigating the code, the lib.py file that the top-level LICENSE file references doesn't exist anymore in `emerge`, it was removed in the `1.4.1 -> 2.0.0` version bump. Now seems to be in `emsutil`. So that project should likely also need the cc0 license, but `emerge` is fine without it.
