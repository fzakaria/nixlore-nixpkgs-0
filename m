From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.13.2-unstable-2025-12-19 -> 0.14.0-unstable-2026-01-19
Date: Mon, 19 Jan 2026 13:38:32 +0000
Message-ID: <481629.r3678132763@nixpkgs.nixlore.dev>
In-Reply-To: <481629@nixpkgs.nixlore.dev>
References: <481629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481629#pullrequestreview-3678132763
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I still use GNOME, I am not the best person to review this package. Adding an `updateScript` should help maintainers merge automated PRs more efficiently.

```diff
-  passthru.tests.nixos = nixosTests.ringboard;
+  passthru = {
+    tests.nixos = nixosTests.ringboard;
+    updateScript = nix-update-script { extraArgs = [ "--version=branch=stable" ]; };
+  };
```
