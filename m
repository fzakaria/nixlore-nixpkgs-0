From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.12.2-unstable-2025-09-23 -> 0.13.2-unstable-2025-12-19
Date: Fri, 19 Dec 2025 23:19:03 +0000
Message-ID: <472514.rc2636552005@nixpkgs.nixlore.dev>
In-Reply-To: <472514.rc2636457041@nixpkgs.nixlore.dev>
References: <472514@nixpkgs.nixlore.dev> <472514.rc2636457041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472514#discussion_r2636552005
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix

Thanks, I'll replace line 96 with:
```
sed -i "s|Exec=ringboard-egui|Exec=$(echo $out/bin/ringboard-egui toggle)|g" $out/share/applications/ringboard-egui.desktop
```
In case it wasn't clear:  ``$out/bin/ringboard-egui`` will (should) turn into a direct link to the egui binary.

What should the comment above this line be?
(IIUC, the current comment doesn't apply anymore, right?)
