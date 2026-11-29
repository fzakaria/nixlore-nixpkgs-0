From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 10:25:47 +0000
Message-ID: <594593.rc4731002489@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4731002489
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix

`cargo-tauri.hook` appends important flags to `gappsWrapperArgs` in `preFixupPhases` (such as `WEBKIT_GST_ALLOWED_URI_PROTOCOLS`, `GST_PLUGIN_SYSTEM_PATH_1_0`, and `__NV_DISABLE_EXPLICIT_SYNC=1` for NVIDIA), which currently get dropped because `wrapGAppsHook3` isn't in this derivation.

Moving `wrapGAppsHook3` and `glib-networking` here lets `cargo-tauri.hook` work as intended, and then `sjmcl` can simply use `makeBinaryWrapper` / `makeWrapper` for the Minecraft runtime libs, JDKs, and env vars.
