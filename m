From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.55.4 -> 0.56.0
Date: Mon, 20 Jul 2026 17:22:16 +0000
Message-ID: <543773.c5025098011@nixpkgs.nixlore.dev>
In-Reply-To: <543773@nixpkgs.nixlore.dev>
References: <543773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543773#issuecomment-5025098011
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprmagnifier appears abandoned upstream, so I wouldn't really worry about the error there. It even fails to build on a standard distro (Arch) using the instructions on the README. I've been able to fix the build by updating it to `gcc16Stdenv` and using the patch below, but maybe we should just mark it as broken and call it a day.
```diff
diff --git a/src/hyprmagnifier.hpp b/src/hyprmagnifier.hpp
index 385130e..eb7edbe 100644
--- a/src/hyprmagnifier.hpp
+++ b/src/hyprmagnifier.hpp
@@ -1,5 +1,7 @@
 #pragma once
 
+#include <mutex>
+
 #include "defines.hpp"
 #include "helpers/LayerSurface.hpp"
 #include "helpers/PoolBuffer.hpp"
```
CC: @MatthewCroughan (maintainer)
