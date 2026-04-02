From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 02:05:22 +0000
Message-ID: <505715.rc3025501811@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025485385@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025501811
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

The alt-tab source imports these modules across a lot of files, so we can't just delete the imports, unless I'm misunderstanding what you're asking?
