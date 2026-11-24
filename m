From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.serializableValueWith: add customization (and lib.types.lua)
Date: Tue, 24 Nov 2026 02:29:04 +0000
Message-ID: <516798.c7120190346@nixpkgs.nixlore.dev>
In-Reply-To: <516798@nixpkgs.nixlore.dev>
References: <516798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516798#issuecomment-7120190346
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This type can be used to create toml, json, lua, etc... types.

Values which can be serialized to a language with the ability to have nested lists and sets.

Unlike lib.types.anything, lists merge like lib.types.listOf in these types.

It exists in nix-wrapper-modules as wlib.types.structuredValueWith

It is a generalization of the lib.types.lua type and is useful for similar tasks, but more generalized.

There are a lot of types in pkgs.formats that have very similar semantics but no type in lib.types only in pkgs.formats. This allows easier creation of those types without a pkgs instance resolved for system.

Here are some examples of its use

https://github.com/nix-community/nix-wrapper-modules/blob/dd4d2130b3e1df56837b11a9be025fcd2774030c/wrapperModules/h/halloy/module.nix#L9-L12

https://github.com/nix-community/nix-wrapper-modules/blob/dd4d2130b3e1df56837b11a9be025fcd2774030c/wrapperModules/n/neovim/module.nix#L11-L14

I honestly forgot I had this PR open, but the type is good.
