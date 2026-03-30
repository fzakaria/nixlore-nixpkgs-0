From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Mon, 30 Mar 2026 01:19:34 +0000
Message-ID: <504588.c4151563379@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4151563379
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Both addressed:

1. **Simplified `buildInputs`** — Removed redundant `&& isLinux` guards since the assert already guarantees `withGui` implies Linux.

2. **`runtimeDependencies` + `autoPatchelfHook`** — Replaced `LD_LIBRARY_PATH` wrapper with `autoPatchelfHook` in `nativeBuildInputs` (conditionally, only when `withGui`) and `runtimeDependencies` for the dlopen'd libraries (vulkan-loader, wayland, libxkbcommon). Follows the rio pattern. The `postInstall` now only wraps kakoune in PATH.
