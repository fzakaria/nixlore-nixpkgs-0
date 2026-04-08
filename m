From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 19:50:27 +0000
Message-ID: <506700.rc3053804244@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053135009@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053135009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053804244
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

Ah, that would be nice (if I understand it correctly!). Still, I suggest we postpone refactors to the removal of `texlive.combine`, which is the main cause of a lot of pain and the combinatorial explosion of things to test. If we change evaluation now, I don't feel like I'd trust the results. I'd rather limp along with the current minimal changes until we can scrap the messy parts.

I'd also have to understand how it interacts with the very special, and intentionally hidden override that we use to build the formats. I guess the `lib.fix` would stay as it is now?
