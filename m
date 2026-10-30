From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _86box{,-with-roms}: use strictDeps and structuredAttrs, migrate roms variant to by-name
Date: Fri, 30 Oct 2026 14:54:07 +0000
Message-ID: <580958.r5714099767@nixpkgs.nixlore.dev>
In-Reply-To: <580958@nixpkgs.nixlore.dev>
References: <580958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580958#pullrequestreview-5714099767
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this! Two things before it can go in:

`strictDeps` quietly drops Wayland. ECM is only in `nativeBuildInputs`, so CMake no longer finds it (`Could NOT find ECM (missing: ECM_DIR)`), and `qtwayland` falls out of the wrapper too. It still builds, but in a headless sway it aborts without Xwayland and otherwise runs under `xcb`. This fixed it for me:

```diff
   ++ lib.optional enableWayland wayland
+  ++ lib.optionals enableWayland [
+    kdePackages.extra-cmake-modules
+    qt5.qtwayland
+  ]
```

The by-name move also breaks `_86box-with-roms.override { enableVncRenderer = true; }`, which works on master. I'd suggest forwarding `@args` to _86box.override, so the variant keeps accepting the same override arguments.

Small things: the second commit title should say `_86box-with-roms`, and if Copilot helped with the commits as well as the PR body, they need `Assisted-by:` trailers.
