From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 30 May 2026 11:42:17 +0000
Message-ID: <487711.c4582721118@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4582721118
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this initiative is not a bad idea, I think that before introduce a new hook we should do much more testing.
E.g.
- if we don't intend to use NIXOS_OZONE_WL anymore (I've never used it so I don't know if it's needed or not), then we should first remove it from all the packages.
- if we intend to pass ELECTRON_FORCE_IS_PACKAGED to every auto-wrapped app, we should first check that it doesn't break stuff unexpectedly. I'm worried about this, cuz parsing process.argv is a non-trivial problem for electron apps.
