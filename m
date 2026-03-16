From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 07:52:04 +0000
Message-ID: <500215.rc2938698667@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938222381@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938222381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938698667
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    zlib
> +  ]
> +  ++ lib.optional opencvSupport (
> +    opencv4.override {
> +      enableGtk2 = true;
> +      enableGtk3 = true;
> +    }
> +  );

Foxglove and xtl are cloned as [submodules](https://github.com/luxonis/depthai-core/tree/main/3rdparty) in the depthAI build process.
The base depthAI package seems to build fine without nanorpc and mcap, they are probably required for the tests or examples.
