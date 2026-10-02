From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solaar: missing libnotify typelib, desktop notifications unavailable
Date: Fri, 02 Oct 2026 11:16:54 +0000
Message-ID: <569407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569407
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solaar 1.1.20 on NixOS 26.11 (x86_64-linux) prints `Notification service is not available: Namespace Notify not available` twice on startup (`nix run nixpkgs#solaar -- --version`). `gi.require_version("Notify", "0.7")` fails because `libnotify` is not in `buildInputs`, so the wrapper never sees `Notify-0.7.typelib`. Adding it next to `upower` fixes that.

@spinus @ysndr @oxalica @ilkecan @Svenum

Assisted-by: Grok Build <Grok 4.7>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569407
