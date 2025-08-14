From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Thu, 14 Aug 2025 12:34:08 +0000
Message-ID: <433639.rc2276504532@nixpkgs.nixlore.dev>
In-Reply-To: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2276504532
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +    homepage = "https://github.com/SamsungDS/libvfn";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ joelgranados ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

Is there any particular reason it only works on these two architectures? If not, then use `lib.platforms.linux`; if there are e.g. native binaries or architecture-specific code, then leave this as is with a comment, and also add:

```nix
    sourceProvenance = with lib.sourceTypes [
      fromSource
      binaryNativeCode
    ];
```
