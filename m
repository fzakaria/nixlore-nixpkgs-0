From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Sat, 04 Oct 2025 17:32:12 +0000
Message-ID: <445315.c3368433986@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3368433986
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `code-cursor` now tries to download and run `node` to install the `cursor-agent` CLI tool.  This `node` executable doesn't work correctly with `nixos` for various reasons.

I patched this [here in my overlay](https://github.com/kylemanna/nix-forge/blob/main/packages/code-cursor/package.nix#L93-L96) by setting a `CURSOR_CLI_BLOCK_CURSOR_AGENT` env variable to tell it not to do this after looking at the `cursor` wrapper script.

I don't like `code-cursor` downloading and installing other tools (`cursor-agent`) behind my back, additionally it breaks things as is the case here.  The preferred approach should be to install the nixpkg for `cursor-cli`.
