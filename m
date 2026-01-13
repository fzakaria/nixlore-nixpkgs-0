From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: Bundle Claude Code CLI
Date: Tue, 13 Jan 2026 12:53:34 +0000
Message-ID: <478565.c3744193780@nixpkgs.nixlore.dev>
In-Reply-To: <478565@nixpkgs.nixlore.dev>
References: <478565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478565#issuecomment-3744193780
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes lgtm but I don't use vscode to test this.

@andresilva I think you don't really need to use VS Code to test this. After building the package with `NIXPKGS_ALLOW_UNFREE=1 nix-build -A vscode-extensions.anthropic.claude-code`, it's just necessary to verify that you can run `result/share/vscode/extensions/anthropic.claude-code/resources/native-binary/claude`. Basically the only issue with the packages was that it never had a suitable Claude Code CLI bundled for my `x86_64-linux` system, it was either the Windows `claude.exe` or a `claude` binary for `aarch64` (not sure whether for Linux or Darwin).
