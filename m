From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sun, 21 Dec 2025 05:30:34 +0000
Message-ID: <472287.c3678476278@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3678476278
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - make `fetchCargoVendor` `override`-able, so we can do `package.overrideAttrs { cargoDeps = previousAttrs.cargoDeps.override { hash = ""; } }`

Please use `cargoDeps.overrideAttrs` instead. We don't want extra custom overriders.

> - let `buildRustPackage` construct `cargoDeps` from `finalAttrs`, so just changing `cargoHash` and friends would work, while we also overriding `cargoDeps`, the user provided will take precedence over the one we constructed.

The problem is, if we reference `cargoHash` *and friends* from `finalAttrs`, do we want to automatically decide on the way to define `cargoDeps` based on `finalAttrs`? (Since you are changing the conditions in the if-ellse statement, you are doing so.) If so, the `cargoDeps` overriding is likely to break when automatic switching happens. That's why I propose to override `passthru.cargoDepsFrom.<name>` to avoid breakage. (This would be beneficial also when we choose not to switch automatically but still construct `cargoDeps` from the main package's `finalAttrs`.)
