From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:40:00 +0000
Message-ID: <491124.rc2813823143@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2813823143
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3606,6 +3606,9 @@ with pkgs;
>      vkbasalt32 = pkgsi686Linux.vkbasalt;
>    };
>  
> +  voxtype-cpu = callPackage ../by-name/vo/voxtype/package.nix { acceleration = null; };

The voxtype-cpu variant is identical to the base voxtype package that is auto-loaded from by-name (both use acceleration = null). Following the pattern used in ollama (lines 378-381), the -cpu variant should use acceleration = false to distinguish it from the base package. This requires updating the assert in package.nix to accept false as a valid value, and changing this line to use acceleration = false.
```suggestion
  voxtype-cpu = callPackage ../by-name/vo/voxtype/package.nix { acceleration = false; };
```
