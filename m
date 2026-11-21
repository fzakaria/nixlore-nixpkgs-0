From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Sat, 21 Nov 2026 19:56:38 +0000
Message-ID: <584256.rc4654689456@nixpkgs.nixlore.dev>
In-Reply-To: <584256.patch.efbbd3e15fd4@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev> <584256.patch.efbbd3e15fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#discussion_r4654689456
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/use-response-file.patch b/pkgs/development/rocm-modules/aotriton/use-response-file.patch
> @@ -0,0 +1,11 @@
> [...]
> +--- a/v3src/CMakeLists.txt
> ++++ b/v3src/CMakeLists.txt
> +@@ -365,6 +365,7 @@ file(STRINGS "${AOTRITON_V2_BUILD_DIR}/Bare.shim" SHIM_CC_FILES ENCODING UTF-8)
> + aux_source_directory(. CC_FILES)
> + aux_source_directory(flash/ FLASH_CC_FILES)
> + aux_source_directory(flash/aiter FLASH_AITER_CC_FILES)
> + add_library(aotriton_v2 SHARED ${SHIM_CC_FILES} ${CC_FILES} ${FLASH_CC_FILES} ${FLASH_AITER_CC_FILES})
> ++set_property(TARGET aotriton_v2 PROPERTY RULE_LAUNCH_LINK "env NIX_CC_USE_RESPONSE_FILE=1")

`${SHIM_CC_FILES}` represents 200k? files when building this change. Those files are packed into a response file by `ninja` and then exploded by the `g++` wrapper back into command line arguments, causing the earlier build failure. The `g++` wrapper behaviour can be toggled via `NIX_CC_USE_RESPONSE_FILE`. 

Looks like the [rocm clr](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/rocm-modules/clr/default.nix#L206) sets `NIX_CC_USE_RESPONSE_FILE` to 0 so I've made the change only for this single `cmake` command rather than unraveling if it should be made somewhere else.
