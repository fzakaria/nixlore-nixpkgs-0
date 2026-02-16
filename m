From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:40:00 +0000
Message-ID: <491124.rc2813823163@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2813823163
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  vulkan-loader,
> +
> +  # one of `[ null "vulkan" ]`
> +  acceleration ? null,
> +}:
> +
> +assert builtins.elem acceleration [
> +  null

The assert should include false as a valid acceleration value to match the pattern used in ollama (see pkgs/by-name/ol/ollama/package.nix:42-48). This would allow distinguishing between the auto-loaded base voxtype package (with acceleration = null) and an explicit voxtype-cpu variant (with acceleration = false).
```suggestion
  null
  false
```
