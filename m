From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Wed, 14 Oct 2026 17:19:36 +0000
Message-ID: <573890.rc4274001351@nixpkgs.nixlore.dev>
In-Reply-To: <573890.rc4273730461@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev> <573890.rc4273730461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#discussion_r4274001351
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix

Prioritization may be the most challenging. Most derivations choose those kinds of features with a whole bunch of `withX` arguments and an assertion; we’d instead want a function like `hostPlatform.select [ { name = "cuda"; condition = { gpu.cuda.capabilities = [ "8.9" ]; } { name = "xpu"; condition = { gpu.levelZero = { }; } ]`
