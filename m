From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 17:10:27 +0000
Message-ID: <573955.rc4297247645@nixpkgs.nixlore.dev>
In-Reply-To: <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4297247645
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix

@mrjbq7 This! NixOS does not use a global `/etc/ld.so.cache` but rather stores the same info for each binary in ELF rpath entries. (Because on NixOS, these paths never change again for a particular binary.)

Factor is special, as you know, in the way that it does not come with a fixed set of libraries but rather dlopen's them. So here, we build a private cache for this particular Factor instance wrapper that has been told about the set of libraries it is supposed to know of.

This can be done rather lightweight, because the actual VM and image can be reused for multiple wrapped instances. See also the `ld.so.cache-from-env.0.102.patch` for the necessary tweaks to Factor.
