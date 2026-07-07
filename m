From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: 2.2.0 -> 2.3.1
Date: Tue, 07 Jul 2026 15:59:46 +0000
Message-ID: <526521.c4905773333@nixpkgs.nixlore.dev>
In-Reply-To: <526521@nixpkgs.nixlore.dev>
References: <526521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526521#issuecomment-4905773333
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here via #539294 which proposes `(glew.override { enableEGL = false; })` as a solution for Meshlab.

It says there

> Since the glew 2.2.0 -> 2.3.1 upgrade (#526521) dropped Arch's egl+glx coexistence patch, the default EGL-enabled glew is built EGL-only (no GLX dispatch table), so glewInit can't read GL_VERSION and meshlab fails to launch with "GLEW initialization failed: Missing GL version".

I see in this PR the removal of the patch:

```
-    # don't make EGL support disable GLX, use the same patch as ArchLinux
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/blob/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch
```

I see in Arch the removal of the patch:

* Commit `upgpkg: 2.3.0-1` https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/dfa7ffb3a91b17ff8498aeed0280077729961283
* Commit `upgpkg: 2.3.0-2; fully disable egl hack - it breaks now symbol exporting and isn't needed anymore ` https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/259c7a60565814d07ce2ccce92a0edc4a8728e5a

But I do not understand what makes that it "isn't needed anymore".

The upstream changelog at https://glew.sourceforge.net/log.html mentiones nothing relevant as far as I can see.
