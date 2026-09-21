From: "Arschik" <Arschik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] responder: write capture logs to a writable path
Date: Mon, 21 Sep 2026 14:37:23 +0000
Message-ID: <565566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565566
X-GitHub-Login: Arschik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SaveToDb() builds the per-host log path from ResponderPATH, which under Nix lives in the read-only store. The failing write aborts the function before the captured hash is printed, so the DB row is written but nothing appears on the console. Route LogDir (settings.py) and the SaveToDb path (utils.py) to /tmp/Responder, matching the existing DB and session-log handling in this derivation.

- Built on platform x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565566
base-commit: 5319d02065d72a2ae15006eb840fc39c83a8b468
