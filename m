From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 02:14:00 +0000
Message-ID: <505715.rc3025520695@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025485385@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025520695
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -1,29 +1,312 @@
> [...]
> +        "$buildDir"
> +        "-lAppCenter"
> +      ];
> +    }}
> +
> +    nixLog "=== Compiling AppCenterApplication ==="
> +    clang -fobjc-arc -fmodules -O2 \
> +      -c ${./stubs/AppCenterApplication.m} -o "$buildDir/AppCenterApplication.o"

Upstream uses Xcode which resolves these via SPM, here in nix we don't have Xcode or SPM, so we compile everything manually with swiftc/clang
