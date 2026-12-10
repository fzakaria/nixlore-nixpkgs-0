From: "floppymonster" <floppymonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo: init at 0.5.11
Date: Thu, 10 Dec 2026 21:54:18 +0000
Message-ID: <589916.c7601750089@nixpkgs.nixlore.dev>
In-Reply-To: <589916@nixpkgs.nixlore.dev>
References: <589916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589916#issuecomment-7601750089
X-GitHub-Login: floppymonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Build failure on NixOS 26.05: test-mcp-server missing during deb bundling

  (Disclosure: this report was put together with AI-assisted analysis — I had Claude dig through the build log and the upstream source to find the root cause. Flagging that up front so you can weigh the 
  diagnosis accordingly; happy to verify anything further myself if useful.)

  Tried building this on a NixOS 26.05 ("Yarara") machine via pkgs.callPackage on commit 776163352708619fa4f2b7494d324b9a195bb4db, and it fails during the Tauri deb-bundling step:

  Error failed to bundle project Failed to build data folders and files: Failed to copy binary from
  "/build/source/target/x86_64-unknown-linux-gnu/release/test_mcp_server" to
  ".../data/usr/bin/test_mcp_server": "/build/source/target/x86_64-unknown-linux-gnu/release/test_mcp_server" does not exist
  error: Cannot build '.../proton-lumo-0.5.11.drv'.

  Root cause: src-tauri/Cargo.toml declares two [[bin]] targets — lumo-desktop (default) and test-mcp-server (src/bin/test_mcp_server.rs), the latter gated behind the test-utils cargo feature. In
  package.nix, test-utils is only enabled via checkFeatures, so it's built for cargo test but not for the actual release build that cargo-tauri.hook bundles from. Tauri's Linux deb bundler appears to
  package every [[bin]] listed in Cargo.toml regardless of feature gating, so it tries to copy a binary that was never compiled for release → the "does not exist" error above.

  This might be environment-dependent — @Airradda's "builds and runs properly" comment suggests a different cargo-tauri version in their nixpkgs revision may have skipped/handled this differently, since
  nothing in tauri.conf.json or tauri.linux.conf.json explicitly lists test_mcp_server as an externalBin/resource — it looks like default bundler behavior picking up all declared bins.

  Possible fixes:
  1. Add buildFeatures = [ "test-utils" ]; alongside the existing checkFeatures so test-mcp-server also gets compiled for the release build and the bundler finds it. Quick, but ships a binary named
  test-mcp-server inside the production .deb — worth confirming that's actually intended for end users.
  2. If it's not intended to ship, exclude it from the bundle instead (e.g. via whatever cargo-tauri/tauri.conf.json mechanism controls which binaries get collected) rather than building it — feels like the
  more correct fix given the binary's name/purpose.

  Happy to test a patch if you want — this is the one thing currently blocking it for me.
