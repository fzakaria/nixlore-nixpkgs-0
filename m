From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uki: the uki module depnds on the toplevel derivation
Date: Sat, 20 Dec 2025 04:28:10 +0000
Message-ID: <471391.c3677365079@nixpkgs.nixlore.dev>
In-Reply-To: <471391@nixpkgs.nixlore.dev>
References: <471391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471391#issuecomment-3677365079
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is by design. This module only serves to create UKIs to be used in image builds.

To use a UKI in the normal NixOS way, the bootloader installer needs to generate it "out of band" (i.e. outside the toplevel derivation).

A UKI cannot be part of the toplevel derivation because it contains the kernel commandline which in turn references the toplevel. Thus creating an infinite recursion.
