From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Wed, 02 Sep 2026 09:14:58 +0000
Message-ID: <558575.rc3912557586@nixpkgs.nixlore.dev>
In-Reply-To: <558575.rc3907134768@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.rc3907134768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3912557586
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -114,6 +139,7 @@ buildNpmPackage (finalAttrs: {
>          fd
>        ]
>      } \
> +      --set PI_PACKAGE_DIR $out/share/pi \

In upstream code, the bun binary looks for package.json and embedded assets relative to the package directory; in our case, we use package.json, theme, assets, and export-html for this. In the Nix package, I put them in $out/share/pi, not next to the binary in $out/bin, so without PI_PACKAGE_DIR, the binary will look in the wrong place
