From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Tue, 01 Dec 2026 07:51:42 +0000
Message-ID: <581960.rc4750833928@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4750833928
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
> @@ -8,39 +8,30 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ghostty-org";
>      repo = "ghostty";
> -    rev = "22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018";
> -    hash = "sha256-tRtgTg/i3w1nFdRHU2IGekfJN8EyP+HARW4MtoUZyqk=";
> +    tag = "vt-${finalAttrs.version}";
> +    hash = "sha256-3XBFm8yq25P9eCdjLWwVwZ0tedWCN39U1FbjYD8C+w4=";
>    };

Just FYI, the recommended packaging practice from upstream is getting source and dependency tarballs directly from release.files.ghostty.org. They have been culled such that each build only needs to download ~10MB total of combined source code, and packagers don't have to do anything except running `zig build`. I'm not sure how well this would be accepted in Nixpkgs but it would make the derivation much simpler.
