From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Fri, 26 Dec 2025 21:40:57 +0000
Message-ID: <474438.c3693395057@nixpkgs.nixlore.dev>
In-Reply-To: <474438@nixpkgs.nixlore.dev>
References: <474438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474438#issuecomment-3693395057
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, sure, but I don't see an easy way to make that work: --file and --attr specify an instance of nixos, not nixpkgs, and as arbitrary nix code, not just a path. So it seems like it would have to evaluate the nix code, do something like `<attr>.pkgs.path` to get a path, then look for `.git` in that?
