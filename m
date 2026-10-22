From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 22 Oct 2026 15:24:37 +0000
Message-ID: <573955.c6344462457@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6344462457
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can’t read/write outside of the (readonly-to-users) Nix store (usually @ `/nix/store`). You can provide inputs thru environment variables to the builder, that’s not gonna allow caching since all users will have different caches (`$XDG_CACHE_HOME`) for this so they can’t be shared as inputs & they can’t be written to as output. The Nix binary cache is global, for all users—so to get any layer cached in that *can* really cut down on time, such as the staging pieces.
