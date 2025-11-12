From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Wed, 12 Nov 2025 21:42:34 +0000
Message-ID: <459651.c3524046115@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3524046115
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across a potential deal-breaker of `<pkg>.overrideAttrs`-based FOD overriding: the `<pkg>.overrideAttrs` arguments are not white-listed, making it prone to typos.

Most generic fetchers, such as `fetchurl` or `fetchgit`, white-list their input arguments. In other words, they use a set pattern without an ellipsis, or pass all their not-explicitly-handled arguments into another fetcher without an ellipsis. The custom `override` inherits such a white-listing behavior, but not `<pkg>.overrideAttrs`.
