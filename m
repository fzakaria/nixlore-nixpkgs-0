From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/komodo-core
Date: Fri, 27 Feb 2026 00:44:44 +0000
Message-ID: <493764.c3970078150@nixpkgs.nixlore.dev>
In-Reply-To: <493764@nixpkgs.nixlore.dev>
References: <493764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493764#issuecomment-3970078150
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue when creating modules for `komodo-core` is handling secrets. If the goal is only to use sops to load secrets such as `JWT_SECRET`, `PRIVATE_KEY`, or `INIT_ADMIN_PASSWORD` from configuration files, the upstream already supports `XXX_FILE` environment variables. In that case, the module only needs to map the SOPS-managed files directly to those variables.

However, the `[secrets]` section in the configuration file is problematic. It does not support loading via `XXXXX_FILE` and instead requires keys and values to be written in plaintext in the config file. Although multiple config files are supported (e.g., placing secrets in a dedicated file), the integration with sops is still awkward: each sops file (per path) effectively represents a single variable, which means the module has to extract secrets from sops and then assemble them into a TOML file containing the `[secrets]` section. This step weakens the security model for secrets, and if there are many secrets, the Nix configuration becomes excessively bloated.
