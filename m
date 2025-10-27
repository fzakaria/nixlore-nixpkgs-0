From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: merge with `ghostty-bin`
Date: Mon, 27 Oct 2025 06:17:11 +0000
Message-ID: <455142.c3449681223@nixpkgs.nixlore.dev>
In-Reply-To: <455142@nixpkgs.nixlore.dev>
References: <455142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455142#issuecomment-3449681223
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC there are some problems with .override not working with callPackage that stopped me from going down this route for the first time, but I'm not an expert on the topic and I'm not sure what to do to avoid/fix that

Yeah, it seems nested invocations are overriden by the top-level one. The only solution I can really see to this right now is moving this out of by name and primitively `import`ing the file...which Isn't Great. Realistically though, I can't find any real usage of `ghostty.override` in the [wild](https://github.com/search?q=language%3ANix+%22ghostty.override%22&type=code) aside from this [singular example](https://github.com/pbek/nixcfg/blob/4dafddd43fb0393ef3d5cf07dffeba4e60f8841c/modules/hokage/programs/ghostty.nix#L13-L44) - which appears to also be a dead code path - so maybe this is acceptable breakage?

I do obviously want to support this though, and we could easily re-introduce this in #453416 through an interface like `ghostty.overrideAttrs (oldAttrs: { unwrapped = oldAttrs.unwrapped.override { ... }; })`
