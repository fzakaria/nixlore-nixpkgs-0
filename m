From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Sun, 03 May 2026 19:35:20 +0000
Message-ID: <513691.rc3178649937@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.2635810a6885@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.2635810a6885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3178649937
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix

Regarding qelectrotech: While the configure file seems to suggest with the "BUILD_WITH_KF5" flag that compilation without KDE components is possible, it actually fails to compile.
There are several references to kwidgetaddons in .ui-files. Some others are "hidden" in .cpp files with an ifdef, but just some of them ([here](https://github.com/qelectrotech/qelectrotech-source-mirror/commit/0a616088ea33f8b39af49fcb28b772e1b01c06ac#diff-48f456e03a8ef9ac21c6f0e8e2802b72da440b5fc599a655579b7335e43fafe7) was a change that properly hides one dependency to KColorButton behind the ifdef, but others remain).

There seems to be work ongoing to update to KDE6: https://qelectrotech.org/forum/viewtopic.php?id=1812&p=7

To me it seems the best way, if kde5 libraries shall be removed from nixpkgs, would be to remove qelectrotech here until it's updated to kde6 or BUILD_WITH_KF5/BUILD_WITHOUT_KF5 works properly.
