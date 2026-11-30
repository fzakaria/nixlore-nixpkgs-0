From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype: fix update script
Date: Mon, 30 Nov 2026 03:52:39 +0000
Message-ID: <595348.r6106681697@nixpkgs.nixlore.dev>
In-Reply-To: <595348@nixpkgs.nixlore.dev>
References: <595348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595348#pullrequestreview-6106681697
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! The update script still fails, but it's unrelated to this PR: `nix-update` 1.17.0's new check that drops patches already applied upstream builds the package with the old `cargoHash`, so the vendor step fails with a hash mismatch. 

It probably affects other `buildRustPackage` packages with patches too. With `nix-update` 1.16.0 the script worked as expected and updated version, source hash and `cargoHash` for `voxtype` 1.3.2.

Reviewed-by: iedame <iedame@users.noreply.github.com>
