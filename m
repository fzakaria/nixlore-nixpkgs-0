From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 07 Apr 2026 09:18:34 +0000
Message-ID: <506150.rc3044024077@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3044011735@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3044011735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3044024077
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      ];
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +      mainProgram = "mpm";
> +    };
> +  };
> +
> +  finalPackage =
> +    if system == "x86_64-linux" then

I use the `system` binding to reduce code duplication as I need to check the host platform twice in this file
