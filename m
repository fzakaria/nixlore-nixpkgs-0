From: "ZeikoFr" <54892453+ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: drop unused pytest-image-diff test dependency
Date: Thu, 19 Nov 2026 17:51:19 +0000
Message-ID: <590535.patch.542a40fb0c10@nixpkgs.nixlore.dev>
In-Reply-To: <590535@nixpkgs.nixlore.dev>
References: <590535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590535/commits/542a40fb0c1000f8809203494ab3ae20b1601286
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped using pytest-image-diff in its QA tests in
cef4b72b ("Remove image-diff from QA", 2023), but kept it in
qa/tests/requirements.txt. It is still auto-loaded by pytest and
pulls in the unmaintained diffimg.

Upstream issue: https://gitlab.com/kicad/code/kicad/issues/26107
---
 pkgs/by-name/ki/kicad/base.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index de4b1ae5ec27..d5d971dd3154 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -167,7 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
         numpy
         pytest
         cairosvg
-        pytest-image-diff
       ]
     ))
     writableTmpDirAsHomeHook
