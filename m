From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-runner: SQLite3 required
Date: Tue, 02 Sep 2025 23:52:09 +0000
Message-ID: <439662.c3247170794@nixpkgs.nixlore.dev>
In-Reply-To: <439662@nixpkgs.nixlore.dev>
References: <439662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439662#issuecomment-3247170794
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/bf837c0b-14af-451a-86a8-22a4fa088922

i for one, can reproduce (instant notification as soon as i launch vscode-runner).
```
$ rm -f /home/bear/.config/VSCodium/User/globalStorage/state.vscdb

$ vscode_runner

...

┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
   INFO │ 💡 Found VSCode executable at /nix/store/y1i27xg00s57r578hbk4i1jj4vnpsri2-vscodium-1.100.13210/bin/codium
   INFO └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
  ERROR ┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
  ERROR │ #0   VSCodeDatabase.getRecentWorkspacePaths (package:vscode_runner/database.dart:90)
  ERROR │ #1   VSCode._updateRecentWorkspacePaths (package:vscode_runner/vscode.dart:28)
  ERROR ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
  ERROR │ 2025-09-02 16:55:16.718
  ERROR ├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄
  ERROR │ ⛔ Unable to open VSCode database file.
  ERROR │ ⛔ Expected file at /home/bear/.config/VSCodium/User/globalStorage/state.vscdb
  ERROR │ ⛔ Make sure sqlite3 is installed.
  ERROR │ ⛔ Error: SqliteException(14): while opening the database, unable to open database file, unable to open database file (code 14)
  ERROR └───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```
