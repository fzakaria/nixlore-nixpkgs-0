From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 14:24:57 +0000
Message-ID: <559623.c5572044403@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5572044403
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, your layout and bundling recommendations are now implemented in `8a1c09e9bac7`.

The package retains bundled Qt dependencies, moves the bundle to `$out/Applications/audacity.app`, and provides `$out/bin/audacity`. It wraps only Audacity’s executable and clears external Qt plugin/QML search paths. Automatic bundle scanning is disabled because it can wrap bundled framework libraries as executables.

The original automatic-wrapping recommendation applied to the store-backed variant. It is not suitable for the retained-bundling variant.

The current approach and validation are described in https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5573316264.
