From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Mon, 03 Nov 2025 03:17:41 +0000
Message-ID: <452315.c3478766149@nixpkgs.nixlore.dev>
In-Reply-To: <452315@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#issuecomment-3478766149
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I changed from your suggestions was to not install nerdfonts by default, since they are quite large, and the main purpose of separating the packages like this was to not have to install bloat.

I can see the reason for doing that. My initial reason for keeping `nerdfonts` in the default `monaspace` package was/is to avoid a breaking change. Previously, `pkgs.monaspace` provided the `nerdfont` variant.

With my proposal, the full set (including `nerdfonts`) remains the default, preserving backward compatibility. At the same time, users gain fine-grained control: they can opt into specific variants like `pkgs.monaspace.static` or `pkgs.monaspace.frozen` to avoid bloat entirely. Before, you would need a custom/modified derivation for that.

The open question is: what should the default set of fonts be? I don’t have a strong preference. For precedent, both `pkgs.nerd-fonts` and `pkgs.google-fonts` both install all fonts by default, despite their size. They then offer mechanisms for users to install specific fonts if desired. That suggests “include all, let users opt out” might be a `nixpkgs` norm.

If we do remove `nerdfonts` from the default font set, we should document it as a breaking change in the [release notes](https://github.com/NixOS/nixpkgs/tree/master/doc/release-notes).  Since `25.11` is currently stabilizing and `master` is frozen for breaking changes, this update would likely target the `26.05` release notes, which haven’t been created yet.
