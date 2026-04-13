From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Mon, 13 Apr 2026 05:55:31 +0000
Message-ID: <509002.c4234159552@nixpkgs.nixlore.dev>
In-Reply-To: <509002@nixpkgs.nixlore.dev>
References: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002#issuecomment-4234159552
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's worth noting that [pointer warp has terrible compositor coverage](https://wayland.app/protocols/pointer-warp-v1#compositor-support), so the old 0003: Implement-glfwSetCursorPosWayland patch which uses [pointer constraints](https://wayland.app/protocols/pointer-constraints-unstable-v1#compositor-support) is a lot better than the [patch that LWJGL-CI included](https://github.com/LWJGL-CI/glfw/commit/3dd05ab6d09405425177706da5fcba9756eafb2c) imo. 

Thanks for pointing this out! After looking into it, I think we should stick with the `pointer constraints` approach, given that we've been using it all along and that the `pointer warp` implementation in LWJGL-CI/glfw does indeed have compatibility risks. Since this is not inherently related to the LWJGL library itself, it should not cause any compatibility issues with LWJGL.

> also, LWJGL GLFW is based on a in-dev version of GLFW 3.5, if it's correct to change the version for glfw3-minecraft independently (idk much about nixpkgs protocol).

In nixpkgs, for source that have changes but have not yet been released, we append `-unstable-` followed by the date of the commit being used. For example, here I would use `3.4-unstable-2026-04-02`.
