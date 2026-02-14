From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sat, 14 Feb 2026 12:07:41 +0000
Message-ID: <490173.r3801717047@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173#pullrequestreview-3801717047
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please adjust the `passthru.updateScript` as well, otherwise update automation will just try to submit a bump back down to 0.8.0.

```diff
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "yaml-cpp-";
+  };
```

To check that this works correctly, you can run:

```
nix-shell maintainers/scripts/update.nix --argstr package yaml-cpp
```
