From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: fails on git deps containing Cargo.toml files requiring nightly
Date: Sun, 08 Feb 2026 12:15:36 +0000
Message-ID: <488218.c3867079567@nixpkgs.nixlore.dev>
In-Reply-To: <488218@nixpkgs.nixlore.dev>
References: <488218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488218#issuecomment-3867079567
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also just set `postBuild` in the fetcher to a script that deletes the `Cargo.toml` files that are causing issues.
(if you're using `buildRustPacakge`, then you can use `depsExtraArgs` (see the `zed-editor` package))
