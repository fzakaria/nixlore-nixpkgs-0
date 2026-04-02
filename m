From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Thu, 02 Apr 2026 00:55:09 +0000
Message-ID: <505253.c4173873835@nixpkgs.nixlore.dev>
In-Reply-To: <505253@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#issuecomment-4173873835
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0001-qgis-fix-build-on-darwin.patch](https://github.com/user-attachments/files/26424416/0001-qgis-fix-build-on-darwin.patch)
Patch file to actually build on darwin successfully with a QGIS.app that loads. Without this patch, the binary references `$out/lib/libqgispython.4.0.0.dylib` (no underscore), but `fix_binary` only rewrites `libqgis_python` (with underscore), so the `install_name_tool -change` never matches.
