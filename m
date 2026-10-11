From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: fix librespot patch
Date: Sun, 11 Oct 2026 15:17:43 +0000
Message-ID: <572850.patch.b69e583d4804@nixpkgs.nixlore.dev>
In-Reply-To: <572850@nixpkgs.nixlore.dev>
References: <572850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572850/commits/b69e583d48048f589e5912f5be2c1e04879290dc
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/librespot.patch | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/librespot.patch b/pkgs/by-name/mu/music-assistant/librespot.patch
index 840a10e27df5..891a1d8969a5 100644
--- a/pkgs/by-name/mu/music-assistant/librespot.patch
+++ b/pkgs/by-name/mu/music-assistant/librespot.patch
@@ -1,17 +1,16 @@
 diff --git a/music_assistant/providers/spotify/helpers.py b/music_assistant/providers/spotify/helpers.py
-index d0f5512b0..b8ac0f329 100644
+index 58623de63..ba3b2ca75 100644
 --- a/music_assistant/providers/spotify/helpers.py
 +++ b/music_assistant/providers/spotify/helpers.py
-@@ -6,6 +6,7 @@
- import os
- import platform
+@@ -9,6 +9,7 @@ import platform
+ import re
+ import tempfile
  import time
 +from shutil import which
  from contextlib import suppress
  from pathlib import Path
  from typing import TYPE_CHECKING, Any
- 
-@@ -28,16 +29,12 @@ async def check_librespot(librespot_path: str) -> str | None:
+@@ -59,16 +60,12 @@ async def get_librespot_binary() -> str:
          except OSError:
              return None
  
