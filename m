From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typescript-svelte-plugin: init at 0.3.52
Date: Wed, 21 Oct 2026 08:33:40 +0000
Message-ID: <552834.c6311663976@nixpkgs.nixlore.dev>
In-Reply-To: <552834@nixpkgs.nixlore.dev>
References: <552834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552834#issuecomment-6311663976
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't you install this using `npm` instead? - @HigherOrderLogic 

Hi, installing it through `npm` is possible in a mutable editor setup. This package is intended for declarative Nix editor integrations.

This is related to pfassina/lazyvim-nix#101. `lazyvim-nix` disables Mason, while LazyVim’s Svelte extra normally resolves `typescript-svelte-plugin` from Mason’s package directory. That PR instead installs the plugin from `nixpkgs` and provides its Nix store path to LazyVim.

The existing svelte-language-server derivation does not expose the built TypeScript plugin. this standalone nixpkgs package allows the module to install and reference the compiled plugin declaratively.
