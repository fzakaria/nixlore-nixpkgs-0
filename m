From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 01:57:19 +0000
Message-ID: <505715.rc3025485385@nixpkgs.nixlore.dev>
In-Reply-To: <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025485385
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

I don't quite understand why we carry those stubs with individual files. Could you comment on that please?
