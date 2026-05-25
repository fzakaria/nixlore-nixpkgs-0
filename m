From: "lulu-berlin" <lulu-berlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?obsidian_(nixpkgs)_1.12.7:_internal_PDF_viewer_fails_to_load_PD?= =?utf-8?q?Fs_(app://_CORS_errors)_=E2=80=94_upstream_AppImage_works?=
Date: Mon, 25 May 2026 02:34:49 +0000
Message-ID: <523846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523846
X-GitHub-Login: lulu-berlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package / system
- Package: nixpkgs obsidian 1.12.7
- Nix store path: /nix/store/1qkzznz9xv4r7ish7avv3kbnlfy7p1mp-obsidian-1.12.7
- OS: NixOS (tested with nixpkgs-unstable)

Problem
Obsidian installed from nixpkgs fails to render PDFs in the internal viewer. The renderer attempts to fetch PDFs via app:// URLs which are blocked, causing PDF.js to throw "Unexpected server response (0)". The upstream AppImage (Obsidian-1.12.7.AppImage) renders the same PDFs correctly on the same machine.

Reproduction steps
1. Install Obsidian from nixpkgs (version in /nix/store above).
2. Launch Obsidian and open a vault containing PDFs.
3. Attempt to open a PDF in the internal viewer.

Observed behavior / logs
Renderer console shows errors like:
Access to XMLHttpRequest at 'app://c64ff0945463755dc74711dc4ed8195463ee/.../SomeFile.pdf?...' from origin 'app://obsidian.md' has been blocked by CORS policy: Cross origin requests are only supported for protocol schemes: chrome, chrome-extension, chrome-untrusted, data, http, https.
Failed to load resource: net::ERR_FAILED
pdf.pdfjs-unexpected-response-error

PDF.js v5.3.34 (build: cc1e2a3e0)
Message: Unexpected server response (0) while retrieving PDF "app://.../SomeFile.pdf"

Main process log when launching nixpkgs binary (excerpt):
2026-05-25 02:23:26 Loaded main app package /nix/store/.../share/obsidian/obsidian.asar
2026-05-25 02:23:27 Checking for update using Github
2026-05-25 02:23:27 App is up to date.

Additional info
- Upstream AppImage Obsidian-1.12.7.AppImage was tested on the same machine and opens PDFs correctly.
- Nix store path above identifies the exact package tested.
- If maintainers need more logs, I can provide full developer console output when opening a PDF with the nixpkgs build or output from launching the nix store binary with --no-sandbox and --remote-debugging-port.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523846
