From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: fix postInstall cleanup
Date: Wed, 18 Mar 2026 16:04:07 +0000
Message-ID: <500839.c4083717886@nixpkgs.nixlore.dev>
In-Reply-To: <500839@nixpkgs.nixlore.dev>
References: <500839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500839#issuecomment-4083717886
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not exactly sure what this solves. Could someone explain to me please? Does `canExecute` not do what we need already?

`emulatorAvailable` is already present before this PR. But if the emulator is present we should then actually use it.

`canExecute` is if the current arch can execute the target arch (that only includes "inferiors" e.g. x86_64-v3 can execute x86_64).
`emulatorAvailable` is a little broader and includes wasm, wine, etc.

For this it doesn't matter that much IMO, but unconditionally removing xtask is self-explanatory.
