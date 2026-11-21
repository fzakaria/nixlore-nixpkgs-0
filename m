From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {rust-bindgen,rustPlatform.bindgenHook}: Reuse clangCompatibleConfig & explicitAbiValue from Clang cc-wrapper
Date: Sat, 21 Nov 2026 11:32:37 +0000
Message-ID: <578047.c7061963215@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047#issuecomment-7061963215
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhere in this area
> 
> (`rust` attrset in `stdenv.*Platform`, `rustcTarget` attribute)
> 
> clangTarget & clangAbi or something.

That seems like the wrong spot to me, since the cc-wrapper also needs this information and shouldn't need to look into an attrset called `rust`. How about a new `clang` attrset in `stdenv.*Platform`, with `target` and `abi` attributes?
