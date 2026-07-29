From: "gabschne" <gabschne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoppscotch: EGL display error
Date: Wed, 29 Jul 2026 07:14:26 +0000
Message-ID: <442373.c5114383217@nixpkgs.nixlore.dev>
In-Reply-To: <442373@nixpkgs.nixlore.dev>
References: <442373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442373#issuecomment-5114383217
X-GitHub-Login: gabschne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue. Seems like it's caused by WebKitGTK failing to initialize the EGL display context via DMA-BUF on certain graphics setups (Wayland/XWayland with NVIDIA/Intel).

So workaround is to set `WEBKIT_DISABLE_DMABUF_RENDERER=1`:
```
WEBKIT_DISABLE_DMABUF_RENDERER=1 hoppscotch
```
