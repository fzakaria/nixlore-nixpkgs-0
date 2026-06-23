From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Tue, 23 Jun 2026 21:58:29 +0000
Message-ID: <509002.c4783840103@nixpkgs.nixlore.dev>
In-Reply-To: <509002@nixpkgs.nixlore.dev>
References: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002#issuecomment-4783840103
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's worth noting that [pointer warp has terrible compositor coverage](https://wayland.app/protocols/pointer-warp-v1#compositor-support), so the old 0003: Implement-glfwSetCursorPosWayland patch which uses [pointer constraints](https://wayland.app/protocols/pointer-constraints-unstable-v1#compositor-support) is a lot better than the [patch that LWJGL-CI included](https://github.com/LWJGL-CI/glfw/commit/3dd05ab6d09405425177706da5fcba9756eafb2c) imo. also, LWJGL GLFW is based on a in-dev version of GLFW 3.5, if it's correct to change the version for glfw3-minecraft independently (idk much about nixpkgs protocol).

patch 0007 allows you to use the legacy warp behaviour with env var `GLFW_USE_LEGACY_CURSOR_WARP` if required on buggy compositors. it should fallback to legacy warp stuff anyway if unsupported by the compositor
