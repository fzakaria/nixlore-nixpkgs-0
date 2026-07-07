From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: add gsettings-desktop-schemas to fix Wayland rendering and file-chooser crash
Date: Tue, 07 Jul 2026 04:45:38 +0000
Message-ID: <539063.c4900217723@nixpkgs.nixlore.dev>
In-Reply-To: <539063@nixpkgs.nixlore.dev>
References: <539063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539063#issuecomment-4900217723
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't resolve the symptoms for me. I managed to fix them by disabling `__structuredAttrs`.

The actual issue appears to be that `__structuredAttrs` is breaking `wrapGAppsHook3`.
See: #530031, and the proper fix: #511330.

I have not gotten around to cherry-picking a0ee89704420278abb4c28c7b974500b0d19d39c to definitively test it.
