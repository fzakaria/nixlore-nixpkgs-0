From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tray icon context menu of Qt 5 apps on KDE
Date: Thu, 19 Mar 2026 12:22:56 +0000
Message-ID: <501275.c4089762936@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275#issuecomment-4089762936
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the list of affected packages, can we maybe just switch to Qt6 versions of those and drop more KF5 instead? Which of those packages are causing issues for you?

The dependency chain is: Any Qt 5 apps running on KDE => kdePackages.plasma-integration.qt5 (which provides a platform theme plugin for Qt 5 apps) => libsForQt5.knotifications (for the KStatusNotifierItem interface)

For me the main user of Qt 5 is KeePassXC, which has not migrated to Qt 6 yet. https://github.com/keepassxreboot/keepassxc/issues/7774
