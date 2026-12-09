From: "gruvw" <gruvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mornye: init at 5.3.1
Date: Wed, 09 Dec 2026 17:03:43 +0000
Message-ID: <589649.rc4860442097@nixpkgs.nixlore.dev>
In-Reply-To: <589649.rc4860254368@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev> <589649.rc4860254368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649#discussion_r4860442097
X-GitHub-Login: gruvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mornye/update.sh b/pkgs/by-name/mo/mornye/update.sh

Thanks for the suggestion. I tested it with an empty `nix.conf`, so no experimental features were enabled:

- `nix store prefetch-file` with no flag fails with `experimental Nix feature 'nix-command' is disabled`.
- With only `--extra-experimental-features nix-command`, it works and returns the expected hash.

So `prefetch-file` doesn't seem to need `flakes`, and I'd rather keep the flag minimal. Happy to add it if you still prefer!
