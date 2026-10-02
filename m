From: "Avandar2024" <Avandar2024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zotero: fix removal of Firefox actors
Date: Fri, 02 Oct 2026 09:57:13 +0000
Message-ID: <569383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569383
X-GitHub-Login: Avandar2024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zotero's `fetch_xulrunner` script removes Firefox actors by matching entries in `ActorManagerParent.sys.mjs`. Newer Firefox releases register these actors with `JSWINDOWACTORS.Name = { ... };` instead of `Name: { ... },`, and may indent the closing delimiter. The old match aborts the build with `AboutTranslations ... not found`.

Update all actor removal patterns to accept both registration forms and closing delimiters.

Verification:
- The patch applies cleanly to the Zotero 10.0.4 script.
- The local Zotero 10.0.2 build proceeds past the reported `AboutTranslations` failure, then stops at a separate missing `aboutaddons.js` compatibility check in firefox-esr-140.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569383
base-commit: 76366bd14d3679c7baf133155b0cbe32a95d9439
