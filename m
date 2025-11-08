From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Sat, 08 Nov 2025 08:09:46 +0000
Message-ID: <459651.c3506134402@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3506134402
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer having `hash` as an argument for consistency. I believe `override` is for functions (e.g. the one defining a package) so I think it shouldn't be used here.

`overrideAttrs` is commonly known as overriding arguments to `stdenv.mkDerivation` or its wrappers defined with `lib.extendMkDerivation` so there should be a pattern for it to support `cargoHash` and equivalents. Fetchers aren't defined with `lib.extendMkDerivation` so I don't know what should be done there 🤔.

Wasn't there a discussion about adding an `overrideHash` somewhere? Though I'm against it because it seems so ad-hoc.

I support that overriding e.g. `cargoHash` resets `cargoDeps`. Basically it means that `finalAttrs.cargoHash` should be used when defining `cargoDeps` in the `mkDerivation` wrapper.
