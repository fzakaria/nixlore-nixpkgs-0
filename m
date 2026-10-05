From: "schnow265" <schnow265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update all Ente packages
Date: Mon, 05 Oct 2026 18:03:03 +0000
Message-ID: <570543.r5418664848@nixpkgs.nixlore.dev>
In-Reply-To: <570543@nixpkgs.nixlore.dev>
References: <570543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570543#pullrequestreview-5418664848
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, few things here (mainly related to `ente-auth`):

1. The stuff which should build on `aarch64-drawin` builds on `aarch64-drawin`.
2. I am currently unable to start ente auth on my steam deck (`x86_64-linux`).
  ```shell
  $ nix run 'nixpkgs#nixpkgs-review' -- pr 570543 --package ente-auth
  $ ./results/ente-auth-x86_64-linux/bin/enteauth # or ente_auth binary
  No provider of eglGetPlatformDisplayEXT found.  Requires one of:
      EGL_EXT_platform_base
  zsh: abort (core dumped)  ./results/ente-auth-x86_64-linux/bin/enteauth
  $ cd nixpkgs/
  $ nix run .#ente-auth
  No provider of eglGetPlatformDisplayEXT found.  Requires one of:
      EGL_EXT_platform_base
  zsh: abort (core dumped)  nix run .#ente-auth
  ```
3. The execution failure persists in an `aarch64-linux` vm.
4. (bit of a personal nitpick) - why are there three packages being updated in here? This PR has a diff of 3214 lines. Is there a specific reason you did not make three separate PRs (one for each package being updated)?

---

btw, as a tip for the future: at least *try* to start the programs you are updating.

I wasted approx. 1.5 hrs (slow internet + low powered linux hardware) to get a **broken build** and at least 30 more minutes setting up an `aarch64-linux` VM.
