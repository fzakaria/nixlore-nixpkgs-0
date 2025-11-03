From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Mon, 03 Nov 2025 11:26:30 +0000
Message-ID: <455551.rc2486147162@nixpkgs.nixlore.dev>
In-Reply-To: <455551.rc2486014572@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.rc2486014572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2486147162
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nativefiledialog-extended/package.nix b/pkgs/by-name/na/nativefiledialog-extended/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    gtk3
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
> +    (lib.cmakeBool "nfd_ROOT_PROJECT" true)

No, it's `nfd_ROOT_PROJECT`

https://github.com/btzy/nativefiledialog-extended/blob/6db343ad341ba2d7166f1a71b5b182a380e5bc08/CMakeLists.txt#L4
