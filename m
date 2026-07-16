From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depot-cli: init at 2.101.73
Date: Thu, 16 Jul 2026 20:17:11 +0000
Message-ID: <541710.r4717360652@nixpkgs.nixlore.dev>
In-Reply-To: <541710@nixpkgs.nixlore.dev>
References: <541710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541710#pullrequestreview-4717360652
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

I reviewed the package path and naming, official source, version, license and metadata, build inputs and phases, Go test execution, installed outputs, version check, and shell completions. I built the exact PR head on x86_64-linux. It passes all 18 tested Go packages, and the version check and Bash, Fish, and Zsh completions work.

##### Required change

`buildGoModule` currently discovers all main packages, so this package installs `buildctl` and `buildkitd` alongside `depot`. Upstream's GoReleaser configuration publishes only `cmd/depot`, and nixpkgs packages BuildKit separately. Please limit the build to `cmd/depot`. To retain the existing full test coverage, the following established pattern works:

```nix
subPackages = [ "cmd/depot" ];

preCheck = ''
  # Test all packages, not only cmd/depot.
  unset subPackages
'';
```

I tested this on current `master`: the output contains only `depot`, all 18 tested Go packages still pass, and the version and completion checks pass.

##### Non-blocking suggestion

Upstream released 2.101.74 after this PR was opened. I tested that release with the required change and the existing `vendorHash`. It builds and passes the same checks, so updating before merge would avoid introducing an already outdated version.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
