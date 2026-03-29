From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 18:56:29 +0000
Message-ID: <504779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

https://github.com/user-attachments/assets/39b0b051-23a8-4650-af61-72d2729482c1

Adds [Headlamp](https://headlamp.dev/), an easy-to-use and extensible Kubernetes web UI. Headlamp is a CNCF Sandbox project under Kubernetes SIG UI.

This PR adds three packages:
- `headlamp-server` — the Go backend, built with `buildGoModule`
- `headlamp-frontend` — the React frontend, built with `buildNpmPackage` using Vite
- `headlamp` — the Electron desktop application with a `.desktop` file and icons, exposing the frontend via `passthru.frontend`

### How it works
- The Go backend (`headlamp-server`) is built with `buildGoModule`
- The React frontend is built with `buildNpmPackage` using Vite
- The Electron app shell is compiled from TypeScript using esbuild
- A wrapper entry point overrides `process.resourcesPath` so Electron finds the frontend and server binary
- The system `electron` package is used instead of bundling Electron

### Note on Kubernetes authentication
Exec-based kubeconfig credential plugins (e.g. `oci-cli`, `aws-cli`, `gcloud`) are expected to be in the user's PATH. Headlamp reads the user's kubeconfig and invokes whatever exec plugin is configured there, so users are responsible for installing the appropriate credential helper for their cluster.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504779
base-commit: be1a18a5095ddbbc8c10b16e0dee3b2fb546a6aa
