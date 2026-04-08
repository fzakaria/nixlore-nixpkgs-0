From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 19:38:15 +0000
Message-ID: <506700.rc3053744727@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053267895@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053744727
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

Let's start from here: I have removed my lazy `let` shortcuts and replaced all references with `finalAttrs.`, so that we do not shadow the function arguments (a bad idea indeed!). I left `withDocs`, `withSources` because they are not arguments.
