From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feishin: 0.12.6 -> 0.21.2
Date: Wed, 26 Nov 2025 09:37:27 +0000
Message-ID: <464713.c3580450475@nixpkgs.nixlore.dev>
In-Reply-To: <464713@nixpkgs.nixlore.dev>
References: <464713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464713#issuecomment-3580450475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meanwhile could you please tell me why repackaging upstream binaries isn't recommended?

1. This is definitely a regression for some who want better auditability.
2. This makes the package only work on specific platforms (for example, arm64 or riscv are most likely missing), and the optimization/compatibility of the software cannot be changed by adjusting the compiler/linker, their arguments, etc.
3. This makes it impossible to easily change behavior by applying patch. For example, when the upstream fixes a bug in a commit, we can do nothing but wait for the upstream to release a new version.
4. This requires us to do a lot of dirty workaround, although you're luckily not doing here just because it's appimage.
5. Upstream precompiled binaries often contain multiple vendor libraries, which we also cannot easily replace and brings security issues. (You can at least replace electron with ones in Nixpkgs here, though)
