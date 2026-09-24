From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openlinkhub: nix run panics because runtime assets are resolved from cwd
Date: Thu, 24 Sep 2026 14:52:38 +0000
Message-ID: <566535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566535
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openlinkhub 0.9.1 package is unusable via `nix run nixpkgs#openlinkhub` from a normal directory. Reproducer: `mkdir -p /tmp/olh-repro && cd /tmp/olh-repro && nix run nixpkgs#openlinkhub`. It immediately panics in `dashboard.loadThemes` at dashboard.go:165 with `Unable to read content of a folder` because the program resolves `static/css/themes` relative to its current working directory. The package installs assets under `$out/opt/OpenLinkHub` but `$out/bin/OpenLinkHub` is a bare symlink, so the required working directory is not established. Running directly from the store asset directory would also fail when the program writes config.json and database profiles. A writable state directory populated with `static` and `web` links to the package and copy-if-absent database data starts and serves the WebUI. The shipped udev rules set `OWNER="openlinkhub"`, but nixpkgs currently provides no NixOS service/user module. I am preparing a PR with packaging and service changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566535
