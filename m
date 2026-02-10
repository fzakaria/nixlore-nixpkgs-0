From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.yy0931.vscode-sqlite3-editor: run chmod on binaries to fix extension
Date: Tue, 10 Feb 2026 21:34:53 +0000
Message-ID: <472862.r3781741330@nixpkgs.nixlore.dev>
In-Reply-To: <472862@nixpkgs.nixlore.dev>
References: <472862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472862#pullrequestreview-3781741330
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to either use `autoPatchelfHook` or  build the binary from source otherwise it will still fail due to incorrect loader:

```
$ ./sqlite3-editor-linux-arm64-gnu 
Could not start dynamically linked executable: ./sqlite3-editor-linux-arm64-gnu
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld 
```

I've also noticed that the `main` branch of the extension is very outdated, e.g., the chmodding logic is not present there.
