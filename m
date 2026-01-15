From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formiko: migrate to by-name, switch to PEP 517, and update GTK deps
Date: Thu, 15 Jan 2026 15:24:36 +0000
Message-ID: <480394.r3666169928@nixpkgs.nixlore.dev>
In-Reply-To: <480394@nixpkgs.nixlore.dev>
References: <480394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480394#pullrequestreview-3666169928
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `formiko` package to the by-name structure, modernizes its build system to use PEP 517, and updates GTK dependencies. The package is a reStructuredText editor/previewer for GTK.

**Changes:**
- Migrated package from `pkgs/applications/editors/formiko/default.nix` to `pkgs/by-name/fo/formiko/package.nix`
- Switched to PEP 517 build system with `pyproject = true`
- Updated GTK dependency from `gtksourceview` to `gtksourceview4`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed old package entry as it is now in by-name |
| pkgs/by-name/fo/formiko/package.nix | New package definition with finalAttrs pattern, PEP 517 build system, updated dependencies |

Comments suppressed due to low confidence (2)
**pkgs/by-name/fo/formiko/package.nix:45**
* The propagatedBuildInputs list contains non-Python system libraries (gtk3, gtksourceview4, gtkspell3, librsvg, webkitgtk_4_1) which should be in buildInputs instead. The propagatedBuildInputs attribute is primarily for Python packages and should not be used for system libraries in Python applications. Additionally, gtk3 and gobject-introspection are duplicated in nativeBuildInputs and should not be in propagatedBuildInputs. Move system libraries to buildInputs.
**pkgs/by-name/fo/formiko/package.nix:38**
* docutils is a Python package but is placed in propagatedBuildInputs instead of the dependencies list. When using pyproject=true and the finalAttrs pattern, Python dependencies should be in the dependencies list. Move docutils to the dependencies list alongside pygobject3.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
