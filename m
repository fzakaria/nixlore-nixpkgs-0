From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 11 Dec 2026 11:14:13 +0000
Message-ID: <552103.c7618620311@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7618620311
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR and #590402 break provisioning when both are applied. `provision.nix` reads the schema from `${stalwart.package.src}/resources/schema/`, but after #590402 `pkgs.stalwart_1` is a `symlinkJoin` wrapper around `stalwart_1.unwrapped` and has no `src`, so evaluating `nixosTests.stalwart1_0` with both PRs on current master fails with `error: attribute 'src' missing` at `provision.nix:162`. Either this module could read `(stalwart.package.unwrapped or stalwart.package).src`, or the wrapper in #590402 could pass `inherit (unwrapped) src;` through. I've worked around it with `package = pkgs.stalwart_1 // { inherit (pkgs.stalwart_1.unwrapped) src; };`, and provisioning works with that.
