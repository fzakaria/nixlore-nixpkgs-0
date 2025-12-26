From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.anthropic.claude-code
Date: Fri, 26 Dec 2025 17:43:15 +0000
Message-ID: <472771.c3693158647@nixpkgs.nixlore.dev>
In-Reply-To: <472771@nixpkgs.nixlore.dev>
References: <472771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472771#issuecomment-3693158647
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems the new version of the extension launches a webview by default instead a terminal, but in that case it tries to launch it's own bundled aarch64 version of claude on x86_64 with qemu  but fails with `qemu-aarch64: Could not open '/lib/ld-musl-aarch64.so.1': No such file or directory`. I fixed this locally by adding the following to my attribute overrides above, and now I can run claude in the webview: 

```nix
postInstall = (old.postInstall or "") + ''
  rm -f $out/share/vscode/extensions/anthropic.claude-code/resources/native-binary/claude
  ln -s ${final.claude-code}/bin/claude $out/share/vscode/extensions/anthropic.claude-code/resources/native-binary/claude
'';
```
