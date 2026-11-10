From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrocket: 23.09 -> 24.12
Date: Tue, 10 Nov 2026 18:50:01 +0000
Message-ID: <577876.rc4529095508@nixpkgs.nixlore.dev>
In-Reply-To: <577876.patch.bd93274e508a@nixpkgs.nixlore.dev>
References: <577876@nixpkgs.nixlore.dev> <577876.patch.bd93274e508a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577876#discussion_r4529095508
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix

Since we're using the gradle hook, which injects some settings that make the build more reproducible, we no longer need to strip the jars separately.
The stripping was taking too long anyways, removing this speeds up the build a bit.
(Don't forget to remove it from the top of the file as well)
