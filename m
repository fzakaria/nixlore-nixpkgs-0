From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Optimizing Dart/Flutter Dependency Management and `buildDartApplication/buildFlutterApplication` Update Workflow
Date: Fri, 27 Feb 2026 09:32:05 +0000
Message-ID: <494657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494657
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Background

The current `pub2nix` approach in `buildDartApplication` requires a detailed `pubspec.lock.json`. While this provides granular control, the current implementation has some drawbacks:

1. **Redundancy:** The JSON file often contains fields unused by Nix, leading to unnecessary file bloat.
2. **Maintenance:** Managing `gitHashes` in a separate Nix attrset is prone to desync and complicates the `nix-update` logic.

I have several ideas for optimizing dependency management and streamlining the update process.

---

#### Proposal 1: Optimizing Dependency Metadata

**A. Moving to a `vendorHash` approach**
Instead of storing individual hashes for every package in the JSON, we could use a single `vendorHash` for the entire dependency set.

* **How it works:** The `pubspec.lock.json` would still be required to define the dependency tree, but the `hash` fields within it (and the external `gitHashes` attrset) could be removed.
* **Pros:** Simplifies the derivation interface; removes the need for manual `gitHashes` management.
* **Cons:** Larger Nix store footprint (potential duplication of package sources between different apps); less granularity in auditing package changes.

**B. Global Dependency Registry**
Maintain a central registry in Nixpkgs for common package versions. hosted package would only reference `(name, version)`, fetching hashes from the registry.

* **Cons:** High maintenance cost; requires a robust script to keep the global registry updated without breaking existing apps.

**C. Minimalist Field Stripping**
Provide a script/hook to strip all non-essential fields from `pubspec.lock.json`.

* **Pros:** Smallest breaking change; reduces file size while keeping granular Nix store paths.
* **Cons:** The size reduction is quite limited, requiring maintainers to use scripts, and these scripts need to be maintained.

---

#### Proposal 2: Modernizing the Update Workflow

I propose adding new options to `buildDartApplication` to facilitate automation with tools like `nix-update`:

** `pubspecLockFile` & `gitHashesFile` Arguments**
Currently, we often pass the content of the lockfile directly. By introducing arguments that accept **file paths** (e.g., `pubspecLockFile = ./pubspec.lock.json;`), we enable better tooling integration.

* **Nix Eval:** Tools can use `nix eval` to find the exact filesystem path of these files.
* **nix-update Integration:** We can add a Dart provider to `nix-update` that writes directly to these files, eliminating the need for manual copy-pasting or complex `sed` commands.

---

#### Seeking Feedback

* Would the community prefer the simplicity of a `vendorHash` over the current granular hashing?
* Is there interest in standardizing `*File` arguments to make `nix-update` integration a first-class citizen for Dart?

CC @NixOS/flutter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494657
