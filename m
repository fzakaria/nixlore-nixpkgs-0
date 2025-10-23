From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Thu, 23 Oct 2025 15:49:14 +0000
Message-ID: <454402.rc2455713094@nixpkgs.nixlore.dev>
In-Reply-To: <454402.patch.a9d62c1d6a30@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.patch.a9d62c1d6a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2455713094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in
> @@ -4,9 +4,8 @@
>  # Project settings
>  project('libresolv', 'c', version : '@version@')
>  add_project_arguments(
> -    '-DCOMMON_DIGEST_FOR_RFC_1321', # To enable legacy `MD5` APIs in CommonCrypto.
> -    # This is not defined automatically by Clang. Not having them defined causes compilation failures.

Intentional to drop the comment? (I’m fine with it.)

Looks like upstream Clang 21 still doesn’t define this, even though Xcode Clang does. I suppose the bridgeOS stuff might have private patches in Apple’s toolchain. More likely they’ll drop support for it than upstream this…
