From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.akonadi: migrate to SQLite
Date: Mon, 22 Jun 2026 00:21:13 +0000
Message-ID: <534084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Akonadi should use the SQLite backend by default.
I suggest we change
https://github.com/NixOS/nixpkgs/blob/e8f2f5af6c6e75e4c3c8a5b21523f0ae6997fcc8/pkgs/kde/gear/akonadi/default.nix#L12
to default to `"sqlite"`, temporarily include `mariadb` in `extraBuildInputs` unconditionally, and automatically run [`akonadi-db-migrator --newengine sqlite`](https://userbase.kde.org/Akonadi#How_do_I_switch_from_MySQL/PostgreSQL_to_SQLite?) in the `programs.kde-pim` module. I'm not sure how the migrator deals with an existing SQLite databse, we might have to make sure it's only run if none exists yet.
Once 26.11 is released, `mariadb` can be removed from `extraBuildInputs` again and we can revert the change to the module.
See https://github.com/NixOS/nixpkgs/pull/533963 for a relevant discussion.
cc @NixOS/qt-kde @tree-sapii

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534084
