From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:45 +0000
Message-ID: <463497.rc2712682974@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712682974
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +
> +      substituteInPlace tools/cmake/modules/egl_headers.cmake \
> +        --replace-fail "GIT_REPOSITORY https://github.com/KhronosGroup/EGL-Registry.git" "URL file://${egl-src}" \
> +        --replace-fail "GIT_TAG 649981109e263b737e7735933c90626c29a306f2" "URL_HASH SHA256=a5238d0588013e17a57e51740c0d547f98f2a8b8465348ebec3177e59ac86326" \
> +        --replace-fail "GIT_PROGRESS TRUE" "LICENSE_FILE \"LICENSE.txt\"" \
> +        --replace-fail "PREFIX \"\''${CMAKE_BINARY_DIR}\"" "#this repository does not contain a license file, but per https://www.khronos.org/legal/Khronos_Apache_2.0_CLA
> +    PREFIX \"\''${CMAKE_BINARY_DIR}\"" \
> +        --replace-fail "LICENSE_URL \"https://www.apache.org/licenses/LICENSE-2.0.txt\"" "LICENSE_URL \"file://${vulkan-src}/LICENSE.txt\""

This replacement is using the Vulkan license for the OpenGL registry. The OpenGL-Registry is licensed under Apache 2.0 (as noted in the comment), but the license URL should point to an actual Apache 2.0 license file, not the Vulkan license.
```suggestion
    PREFIX \"\''${CMAKE_BINARY_DIR}\""

      substituteInPlace tools/cmake/modules/egl_headers.cmake \
        --replace-fail "GIT_REPOSITORY https://github.com/KhronosGroup/EGL-Registry.git" "URL file://${egl-src}" \
        --replace-fail "GIT_TAG 649981109e263b737e7735933c90626c29a306f2" "URL_HASH SHA256=a5238d0588013e17a57e51740c0d547f98f2a8b8465348ebec3177e59ac86326" \
        --replace-fail "GIT_PROGRESS TRUE" "LICENSE_FILE \"LICENSE.txt\"" \
        --replace-fail "PREFIX \"\''${CMAKE_BINARY_DIR}\"" "#this repository does not contain a license file, but per https://www.khronos.org/legal/Khronos_Apache_2.0_CLA
    PREFIX \"\''${CMAKE_BINARY_DIR}\""
```
