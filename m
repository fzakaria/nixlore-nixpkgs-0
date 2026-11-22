From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 06:34:04 +0000
Message-ID: <591571.c7075400884@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7075400884
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, someone already regressed what I tried not to do earlier this year, which is referencing `pkgsCross` on a path that can be used in Hydra. This is quite unfortunate since it breaks how stdenv is designed. I would greatly prefer not to make it worse so I can clean it up later without breaking people. 

Nixpkgs is the thing that builds packages, so it is not very coherent to try and separate what happens after a package is built, since we must be aware of how it is built. Especially in the cross compilation case where Nixpkgs is deeply aware of everything.
