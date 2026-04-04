From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Sat, 04 Apr 2026 07:21:28 +0000
Message-ID: <505715.rc3035273498@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025485385@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3035273498
X-GitHub-Login: viraptor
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

Yeah, that's fine. I just dug into what the deps actually do:
- LetsMove - simple dialog for moving the application to the usual mac folder (we don't do that in nix)
- AppCenter - reporting crashes... maybe? but may not be useful for nix env
- Sparkle - autoupdate library (we don't do that here)

It feels a bit weird how they're stubbed, but 🤷 if it works 👍
