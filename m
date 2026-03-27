From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyponcloud: init at 0.9.0
Date: Fri, 27 Mar 2026 04:14:58 +0000
Message-ID: <502299.c4140032630@nixpkgs.nixlore.dev>
In-Reply-To: <502299@nixpkgs.nixlore.dev>
References: <502299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502299#issuecomment-4140032630
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tests.home-assistant-component-tests.hypontech` failure is a stale snapshot in upstream Home Assistant, not a problem with the `hyponcloud` package itself.

The snapshot file has wrong `aliases` values for the three Rooftop plant entities. They're stored as `list([None,])` when the actual runtime value is `set({})`.

I'll add the failing test to `extraDisabledTestPaths` in tests.nix. This should get resolved on the next HA release when someone runs `--snapshot-update` upstream.
