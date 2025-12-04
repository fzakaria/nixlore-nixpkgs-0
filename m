From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.full deprecation breaking kdePackage.full too
Date: Thu, 04 Dec 2025 22:14:12 +0000
Message-ID: <467936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467936
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the qt6.full deprecation in https://github.com/NixOS/nixpkgs/commit/f3d874fb9d2240ecacdfd6e2ce75cd442243a04e (/cc @K900)
also breaks configurations that try to install kdePackages.full within e.g. users.users.user.packages but the currently shown error message only mentions qt6.full. In addition the stack trace also does not mention kdePackages.full either.

Therefore it is quite difficult to identify that kdePackages.full being included is what is causing this error.

See https://cryptpad.fr/code/#/3/code/view/67ec675d258776b74385987ce453251f/


This could be caused by pkgs/kde/default.nix not removing the full attribute when building the allPackages variable (but could be somewhere else, I don't fully understand how this alias/inheritance is working here).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467936
