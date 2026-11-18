From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Wed, 18 Nov 2026 23:00:11 +0000
Message-ID: <551532.rc4622033393@nixpkgs.nixlore.dev>
In-Reply-To: <551532.rc4621860087@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.rc4621860087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4622033393
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix

Agreed. API core 6.1.1 expects Protun at commit `14948c5`, but downloading that commit from the public [Protun](https://github.com/ProtonVPN/protun) repository returns 404. We use the public `v2.2.1` release because it matches the version in `Cargo.lock`. We pin the archive by hash and copy its source into `dependencies/protun`, where Cargo expects it. If Proton makes `14948c5` available in the public repository, we can use the exact commit instead of the release tag.

EDIT: I am going to open an upstream issue regarding this.
