From: "Sim-hu" <Sim-hu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ntfy-sh: add credentialsFile option for runtime secrets
Date: Sun, 22 Mar 2026 12:49:09 +0000
Message-ID: <502194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502194
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #352461

## Description

Adds a `credentialsFile` option to the ntfy-sh module that allows merging a YAML secrets file with the main configuration at runtime. This makes it straightforward to use secret management tools like sops-nix or agenix with ntfy-sh.

The existing `environmentFile` option works for some settings, but not all ntfy config options have environment variable equivalents. This approach merges the secrets YAML into the generated config via `yq` in ExecStartPre, following the same pattern used by the transmission module's `credentialsFile`.

## Usage

```nix
services.ntfy-sh = {
  enable = true;
  settings.base-url = "https://ntfy.example.com";
  credentialsFile = config.sops.secrets.ntfy.path;
};
```

Where the secrets file contains:

```yaml
smtp-sender-pass: "secret"
web-push-private-key: "..."
```

## Implementation

- ExecStartPre uses `yq eval-all` to deep-merge the Nix store config with the credentials file
- Merged config is written to `/run/ntfy-sh/server.yml` with mode 600
- Uses `"+"` prefix so the script runs as root to read potentially protected secrets files
- Falls back to the Nix store config when `credentialsFile` is not set (no behavior change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502194
base-commit: 98281db8ee0121573833b1a29975b1e1dc6bf6b7
