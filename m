From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isa-l: silence pointer warnings to fix build with Clang 23
Date: Tue, 01 Dec 2026 14:11:05 +0000
Message-ID: <592616.r6132952962@nixpkgs.nixlore.dev>
In-Reply-To: <592616@nixpkgs.nixlore.dev>
References: <592616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592616#pullrequestreview-6132952962
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with `.override { stdenv = pkgs.llvmPackages_23.stdenv; }` as we don't have the resources to bootstrap darwin stdenv, but it all looks reasonable. lld we assume is just ld64 being old/bad and we're hopefully on lld by default for 27.05, so seems like a perfectly cromulent change.

edit: and fine on hydra: https://hydra.nixos.org/build/355900350#tabs-summary

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
