From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 16:45:31 +0000
Message-ID: <573885.rc4273648980@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.a0866fb7777e@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.a0866fb7777e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273648980
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff b/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
> @@ -12,12 +11,12 @@ index 172f6681b8..d3ddbb2f15 100644
>  +            if(NOT INST_TARGETS)
>  +                # No valid GPU targets for this source, compile for 90a as fallback
>  +                # so the add_device…instances and hip_fatbin… symbols still exist
> -+                set(offload_targets "--offload-arch=gfx90a")
> ++                string(APPEND offload_targets "--offload-arch=gfx90a ")

Append to what?
