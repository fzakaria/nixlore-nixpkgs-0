From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sat, 20 Dec 2025 13:55:13 +0000
Message-ID: <472287.c3677839631@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3677839631
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we are limiting the overrideAttrs interface to `cargoHash` and `cargoHash` (and the shared unpacking and patcching attributes). Is that correct?

I'm rather new to this field so please take my words with a grain of salt.

My anticipation is that we do the following:
- make `fetchCargoVendor` `override`-able, so we can do `package.overrideAttrs { cargoDeps = previousAttrs.cargoDeps.override { hash = ""; } }`
- let `buildRustPackage` construct `cargoDeps` from `finalAttrs`, so just changing `cargoHash` and friends would work, while when also overriding `cargoDeps`, the user provided will take precedence over the one we constructed.
