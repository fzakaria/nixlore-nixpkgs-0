From: "onehumankindness" <onehumankindness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] convertx: init at 0.16.1
Date: Tue, 14 Apr 2026 04:20:44 +0000
Message-ID: <509813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509813
X-GitHub-Login: onehumankindness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add ConvertX, a self-hosted online file converter supporting 1000+ formats
- Uses Bun runtime with TypeScript
- Wraps converters: FFmpeg, LibreOffice, Pandoc, Calibre, Inkscape, Ghostscript, Poppler, ImageMagick, etc.

## Features

- Web UI for file conversion
- Supports document formats (DOCX, ODT, PDF, EPUB, etc.)
- Supports image formats (PNG, JPEG, WebP, HEIF, etc.)
- Supports audio/video via FFmpeg
- Optional OCR via Tesseract
- Configurable via environment variables

## Testing

Built and tested locally on NixOS 25.11:
- `nix build .#convertx` - builds successfully
- Service starts and responds to healthcheck
- DOCX → Markdown conversion verified via pandoc
- EPUB → Markdown conversion verified via pandoc

## Notes

- Uses fixed-output derivation for node_modules (Bun lockfile)
- Patches hardcoded `./data` paths to use `DATA_DIR` environment variable
- Large optional dependencies (texliveFull, dcraw) commented out with notes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509813
base-commit: a2aebce876a699a0d9efe308d000039189961c8f
