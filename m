From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Wed, 14 Oct 2026 18:09:23 +0000
Message-ID: <573890.rc4274494077@nixpkgs.nixlore.dev>
In-Reply-To: <573890.rc4273730461@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev> <573890.rc4273730461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#discussion_r4274494077
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix

It's tempting to steer this in the combinatorial "version solving" direction from here, but I'd be wary and stick to any naive and "greedy" `withX`-like approach for now. We don't have a good way of saying how broadly (which scopes) a configuration should apply, and in practice only the global configuration is "safe". This is a problem not just for accelerators, but e.g. for projects like `rerun`, where you might compile e.g. a wasm target as part of the native derivation.

So really it's about mixing platforms within the same scope or same derivation. Native+CUDA, native+shaders, native+wasm, native+javascript and css.
