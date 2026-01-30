From: "dillonfrederica" <dillonfrederica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tabby: 0.28.0 -> 0.32.0
Date: Fri, 30 Jan 2026 14:19:56 +0000
Message-ID: <485346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485346
X-GitHub-Login: dillonfrederica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update tabby from 0.28.0 to 0.32.0.

Description
This PR updates tabby to the latest version and fixes several build issues related to the Nix sandbox.

Hi @ghthor, I've updated Tabby to 0.32.0 and fixed the sandbox build issue caused by the Swagger UI download. Could you please take a look?

Changes
Updated version, hash, and cargoHash to 0.32.0.

Fixed sandbox build: The utoipa-swagger-ui crate now attempts to download Swagger UI assets during the build phase, which fails due to network isolation. I have added fetchurl to pre-fetch these assets and injected the local path via SWAGGER_UI_DOWNLOAD_URL in preBuild.

Submodules: Set fetchSubmodules = true as it is now required for the internal llama-cpp-server components.

Changelog: https://github.com/TabbyML/tabby/releases/tag/v0.32.0

Things done
Built on platform:

[x] x86_64-linux

Tested, as applicable:

[x] Tested basic functionality of all binary files, usually in ./result/bin/.

Verified by running tabby --version which returns 0.32.0.

Verified that tabby serve starts correctly.

Nixpkgs Release Notes

[x] Package update: when the change is major or breaking.

[x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485346
base-commit: 413a3b119ac8ce71318f4a7a440f1abf4aacb120
