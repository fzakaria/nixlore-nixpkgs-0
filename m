From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: versionCheckHook: cannot set empty `versionCheckProgramArg`
Date: Tue, 24 Mar 2026 19:55:06 +0000
Message-ID: <503136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503136
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title says. Setting `versionCheckProgramArg = "";` or `versionCheckProgramArg = [ ];` will make the hook try the default `--version` and `--help` args instead of just without the args.

Actually I don't really understand what the purpose of separating `versionCheckProgram` and `versionCheckProgramArg` into two arguments is. I think `versionCheckProgram = "${placeholder "out"}/bin/foo --version";` or `versionCheckProgram = [ "${placeholder "out"}/bin/foo" "--version" ];` is better.

CC @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503136
