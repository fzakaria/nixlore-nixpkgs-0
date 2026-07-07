From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: use oo7 for Secret portal
Date: Tue, 07 Jul 2026 22:15:08 +0000
Message-ID: <539086.c4909527462@nixpkgs.nixlore.dev>
In-Reply-To: <539086@nixpkgs.nixlore.dev>
References: <539086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539086#issuecomment-4909527462
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**P1 fixes:**

- **custom_node_path FileNotFoundError under systemd**: regenerated `use-writable-runtime-paths.patch` against the 0.27.0 base. The `--base-directory` default now falls back to `/var/lib/comfyui` when both `XDG_DATA_HOME` and `HOME` are unset, so systemd units without `User=` no longer produce `/.local/share/comfyui/custom_nodes`.

- **PYTHONPATH pollution**: added `--unset NIX_PYTHONPATH --unset PYTHONPATH` to the `makeBinaryWrapper` call.

- **comfy-aimdo `aimdo.so` loading**: added `addDriverRunpath` postFixup so CUDA shared libraries are found at runtime.

**Build fixes (0.27.0 migration):**

- Added missing `comfyui-workflow-templates-json` and `comfyui-workflow-templates-media-assets-01` to `comfyui-workflow-templates` dependencies (these are new subpackages in the 0.27.0 release).

- Fixed hash for `comfyui-workflow-templates-json` 0.1.1 and `comfyui-workflow-templates-media-assets-01` 0.1.0 (SRI values were stale from the version bump).
