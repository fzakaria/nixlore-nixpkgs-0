From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Fri, 03 Apr 2026 01:07:56 +0000
Message-ID: <505715.rc3031007145@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025485385@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3031007145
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

> We do have spm

Ahh right, it was (and it is rn too) late for me so I got mixed up a bit

> some feature that fails in this case?

AFAIK swiftpm in nixpkgs (via swiftpm2nix) is designed for building complete SPM, projects, not individual library deps to link into a separate manual build. So I think we'd still need manual compilation for LetsMove (no Package.swift), the 3 stubs, and the app itself?
