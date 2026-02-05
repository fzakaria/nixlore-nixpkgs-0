From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Thu, 05 Feb 2026 04:11:43 +0000
Message-ID: <486785.c3850972296@nixpkgs.nixlore.dev>
In-Reply-To: <486785@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#issuecomment-3850972296
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've aggregated all of the release notes below. There was 1 noted security fix, v1.100.0. There is 1 breaking change, minimum browser requirements were changed.

I've messed up the code-server versions below. Should still be mostly applicable. I think the changes can be summarized as following:

# Code Server v4.108.2
- Update to Code from 1.91.1 -> 1.108.2

### Breaking changes
- (v4.92.2) Dropped a patch that changed the compile target from es2022 to es2020 because it no longer works with the way VS Code uses static properties. This may break older browsers, so those browsers will either have to be updated or use an older version of code-server.

### Security
- (v4.100.0) Validate that ports in the path proxy are numbers, to prevent proxying to arbitrary domains.

### Added
- (v4.107.0) New `--cookie-suffix` flag that can be used to add a suffix to the cookie when using the built-in password authentication. You can use this to avoid collisions with other instances of code-server.
- (v4.107.0) Support a new property `authorizationHeaderToken` on the extension gallery configuration. This will be added to marketplace requests as a bearer token using the `Authorization` header.
- (v4.102.0) Custom strings can be configured using the `--i18n` flag set to a JSON file. This can be used for either translation (and can be used alongside `--locale`) or for customizing the strings. See [./src/node/i18n/locales/en.json](./src/node/i18n/locales/en.json) for the available keys.
- (v4.100.0) Trusted domains for links can now be set at run-time by configuring `linkProtectionTrustedDomains` in the `lib/vscode/product.json` file or via the `--link-protection-trusted-domains` flag.
- (v4.99.3) Added `--skip-auth-preflight` flag to let preflight requests through the proxy.
- (v4.97.1) Added back macOS amd64 builds.
- (v4.96.1) Dark color scheme for login and error pages.
- (v4.93.1) Added `--abs-proxy-base-path` flag for when code-server is not at the root.

### Changed
- (v4.100.0) Disable extension signature verification, which previously was skipped by default (the package used for verification is not available to OSS builds of VS Code) but now reportedly throws hard errors making it impossible to install extensions.
- (v4.97.1) Softened dark mode login page colors.
- (v4.94.2) Switched from yarn to npm to mirror VS Code's switch. This should not affect most users, but if you work on code-server please take note that everything uses npm now.

### Fixed
- (v4.104.0) Fix "extension not found" errors from Open VSX when trying to install the latest version of an extension.
- (v4.101.2) Fix web views not loading due to 401 when requesting the service worker.
- (v4.100.0) Flags with repeatable options now work via the config file.

---

original upgrade note aggregation

---

# Code v1.108.2
- Update to Code 1.108.2

Collapsed Code updates: v1.107.1 -> 1.108.1
# Code v1.108.1
- Update to Code 1.108.1

# Code v1.108.0
- Update to Code 1.108.0

# Code v1.107.1
- Update to Code 1.107.1

# Code v1.107.0
- Update to Code 1.107.0

### Added

- New `--cookie-suffix` flag that can be used to add a suffix to the cookie when
  using the built-in password authentication. You can use this to avoid
  collisions with other instances of code-server.
- Support a new property `authorizationHeaderToken` on the extension gallery
  configuration. This will be added to marketplace requests as a bearer token
  using the `Authorization` header.

Collapsed Code updates: v1.104.1 -> v1.106.3
# Code v1.106.3
- Update to Code 1.106.3

# Code v1.106.2
- Update to Code 1.106.2

# Code v1.106.0
- Update to Code 1.106.0

# Code v1.105.1
- Update to Code 1.105.1

# Code v1.105.0
- Update to Code 1.105.0

# Code v1.105.0
- Update  Code 1.105.0

# Code v1.104.3
- Update to Code 1.104.3.

# Code v1.104.2
- Update to Code 1.104.2.

# Code v1.104.1
- Update to Code 1.104.1.

# Code v1.104.0
- Update to Code 1.104.0.

### Fixed
- Fix "extension not found" errors from Open VSX when trying to install the
  latest version of an extension.

Collapsed Code updates: v1.102.1 -> v1.103.2
# Code v1.103.2
- Update to Code 1.103.2.

# Code v1.103.1
- Update to Code 1.103.1.

# Code v1.103.0
- Update to Code 1.103.0.

# Code v1.102.3
- Update to Code 1.102.3.

# Code v1.102.2
- Update to Code 1.102.2.

# Code v1.102.1
- Update to Code 1.102.1.

# Code v1.102.0
- Update to Code 1.102.0.

### Added

- Custom strings can be configured using the `--i18n` flag set to a JSON
  file. This can be used for either translation (and can be used alongside
  `--locale`) or for customizing the strings. See
  [./src/node/i18n/locales/en.json](./src/node/i18n/locales/en.json) for the
  available keys.

# Code v1.101.2
- Update to Code 1.101.2.

### Fixed
- Fix web views not loading due to 401 when requesting the service worker.

Collapsed Code updates: v1.100.1 -> v1.101.1
# Code v1.101.1
- Update to Code 1.101.1.

# Code v1.101.0
- Update to Code 1.101.0.

# Code v1.100.3
- Update to Code 1.100.3.

# Code v1.100.2
- Update to Code 1.100.2.

# Code v1.100.1
- Update to Code 1.100.1.

# Code v1.100.0
- Update to Code 1.100.0.

### Added
- Trusted domains for links can now be set at run-time by configuring
  `linkProtectionTrustedDomains` in the `lib/vscode/product.json` file or via
  the `--link-protection-trusted-domains` flag.

### Changed
- Disable extension signature verification, which previously was skipped by
  default (the package used for verification is not available to OSS builds of
  VS Code) but now reportedly throws hard errors making it impossible to install
  extensions.

### Fixed
- Flags with repeatable options now work via the config file.

### Security
- Validate that ports in the path proxy are numbers, to prevent proxying to
  arbitrary domains.

# Code v1.99.3
- Update to Code 1.99.3.

### Added
- Added `--skip-auth-preflight` flag to let preflight requests through the
  proxy.

Collapsed Code updates: v1.97.2 -> v1.99.2
# Code v1.99.2
- Update to Code 1.99.2.

# Code v1.99.1
- Update to Code 1.99.1.

# Code v1.99.0
- Update to Code 1.99.0.

# Code v1.98.2
- Update to Code 1.98.2.

# Code v1.98.0
- Update to Code 1.98.0.

# Code v1.97.2
- Update to Code 1.97.2.

# Code v1.97.1
- Update to Code 1.97.1.

### Added
- Added back macOS amd64 builds.

### Changed
- Softened dark mode login page colors.

# Code v1.96.4
- Update to Code 1.96.4.

# Code v1.96.2
- Update to Code 1.96.2.

# Code v1.96.1
- Update to Code 1.96.1.

### Added
- Dark color scheme for login and error pages.

Collapsed Code updates: v1.95.1 -> v1.95.3
# Code v1.95.3
- Update to Code 1.95.3.

# Code v1.95.2
- Update to Code 1.95.2.

# Code v1.95.1
- Update to Code 1.95.1.

# Code v1.94.2
- Updated to Code 1.94.2.

### Changed
- Switched from yarn to npm to mirror VS Code's switch. This should not affect
  most users, but if you work on code-server please take note that everything
  uses npm now.

# Code v1.93.1
- Updated to Code 1.93.1.

### Added
- Added `--abs-proxy-base-path` flag for when code-server is not at the root.

# Code v1.92.2
- Updated to Code 1.92.2.

### Breaking changes
- Dropped a patch that changed the compile target from es2022 to es2020 because
  it no longer works with the way VS Code uses static properties. This may break
  older browsers, so those browsers will either have to be updated or use an
  older version of code-server.
