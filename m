From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Thu, 24 Sep 2026 06:08:34 +0000
Message-ID: <555841.rc4090466594@nixpkgs.nixlore.dev>
In-Reply-To: <555841.rc3867917797@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev> <555841.rc3867917797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#discussion_r4090466594
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
> @@ -59,13 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
>      xvfb-run
>    ];
>  
> -  doCheck = !stdenv.hostPlatform.isDarwin;
> +  # Tests fail in the Nix sandbox due to dbus-daemon initialization issues

I see, the issue was that I was building this inside a Docker container. Because of this, the build was executing as root. The issue happens when the Nix build sandbox isolates the environment and strips away access to standard system files. When the tests try to initialize dbus-daemon, it attempts to look up the password database for UID 0, fails to find it in the sandbox, and crashes.

I apologize for the oversight. I have fixed it in the latest commit https://github.com/NixOS/nixpkgs/pull/555841/commits/b136bf6c5a45a6e697d6ff96277e0dcea35d4a88 ; also corrected the PR description.
