From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: 3.4 -> 3.5.1
Date: Sun, 30 Aug 2026 21:59:36 +0000
Message-ID: <557033.r5062001599@nixpkgs.nixlore.dev>
In-Reply-To: <557033@nixpkgs.nixlore.dev>
References: <557033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557033#pullrequestreview-5062001599
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `glfw3-minecraft` since some of the patches from https://github.com/BoyOrigin/glfw-wayland/patches no longer apply.

So I did some digging around and some testing (on KDE Plasma, using kwin_wayland and mc 1.16, which requires the patchset), and thankfully this is quite trivial to rebase:

- [Patch 1](https://github.com/BoyOrigin/glfw-wayland/blob/main/patches/0001-Key-Modifiers-Fix.patch): This one needs a (trivial, see bellow) rebase, but I'm not sure what it's actually used for, perhaps it can be dropped?
- [Patch 2](https://github.com/BoyOrigin/glfw-wayland/blob/main/patches/0002-Fix-duplicate-pointer-scroll-events.patch): Is [fixed upstream](https://github.com/glfw/glfw/commit/001f94eaa7b47d84cb64d721fbd24ab4cc44ef4b), so we can drop it
- [Patch 3](https://github.com/BoyOrigin/glfw-wayland/blob/main/patches/0003-Implement-glfwSetCursorPosWayland.patch): This one needs a rebase, but there are two opened PR to fix this. I only tested one which I fetchpatch'ed https://patch-diff.githubusercontent.com/raw/glfw/glfw/pull/2772.patch and can confirm it does wrap the pointer correctly
- Patch 4: Doesn't need a rebase
- Patch 5: Same, no rebase needed

Here's my local diff for testing this [rebase.patch](https://github.com/user-attachments/files/31621987/rebase.patch).

(P.S. Sorry if any of this is messy, I have an headache at the moment.)
