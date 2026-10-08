From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Thu, 08 Oct 2026 15:17:42 +0000
Message-ID: <565558.rc4220799959@nixpkgs.nixlore.dev>
In-Reply-To: <565558.rc4197433531@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.rc4197433531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4220799959
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix

It does check for a fixed size. Another example of something that could mess this assumption up is the nix store location ($NIX_STORE), which is configurable, and the test assumption would ultimately fail if set to something with a different size than the default one (/nix/store).
