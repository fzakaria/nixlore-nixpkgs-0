From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Mon, 09 Nov 2026 20:59:02 +0000
Message-ID: <583516.rc4517907252@nixpkgs.nixlore.dev>
In-Reply-To: <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.patch.164f3e914bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4517907252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    substituteInPlace ouster_library/CMakeLists.txt \
> +      --replace-fail 'elseif(TARGET ouster_perception AND WIN32)' 'elseif(TARGET ouster_perception)' \
> +      --replace-fail '        EXPORT ouster-sdk-targets' ""
> +    # Discover the OpenGL target exported by the static visualizer library.
> +    substituteInPlace cmake/OusterSDKConfig.cmake.in \
> +      --replace-fail 'if(OUSTER_SDK_COMPONENT_SHARED)' 'if(OUSTER_SDK_COMPONENT_SHARED AND NOT TARGET OusterSDK::shared_library)' \
> +      --replace-fail 'find_package(PNG REQUIRED)' 'find_package(PNG REQUIRED)
> +      find_dependency(OpenGL)'

This should also be a patch
