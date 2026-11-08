From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.8 -> 0.10.0
Date: Sun, 08 Nov 2026 17:22:19 +0000
Message-ID: <583982.c6724616578@nixpkgs.nixlore.dev>
In-Reply-To: <583982@nixpkgs.nixlore.dev>
References: <583982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583982#issuecomment-6724616578
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.10.0 includes cjpais/Handy#2360, I think the wrapper should stop setting `WEBKIT_DISABLE_DMABUF_RENDERER 1` in `preFixup`.

Handy now chooses the WebKit renderer itself, based on the WebKitGTK version ([`src-tauri/src/webkit_renderer.rs`](https://github.com/cjpais/Handy/blob/v0.10.0/src-tauri/src/webkit_renderer.rs)):

- on 2.54+ it sets `WEBKIT_DMABUF_RENDERER_FORCE_SHM=1`
- on older versions it falls back to `WEBKIT_DISABLE_DMABUF_RENDERER=1`

Explicitly set values still take priority. That means the wrapper's `--set` skips this logic, and on WebKitGTK 2.54 the recording overlay ends up mostly transparent (cjpais/Handy#2166). Upstream's own `flake.nix` removed the same flag in that PR.
