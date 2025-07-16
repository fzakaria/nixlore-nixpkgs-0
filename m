From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 16 Jul 2025 12:29:07 +0000
Message-ID: <425773.c3078358635@nixpkgs.nixlore.dev>
In-Reply-To: <425773@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3078358635
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things to consider:

- should we update mkDerivation to retain the old getAllOutputNames behavior? This would trigger a rebuild for all packages in nixpkgs with `__structuredAttrs = true`...
- should we rework the `postFixup` hook?
- to reduce rebuilds, I can change the derivation to only use `concatStringsSep` on JDK8. Do I do this?
