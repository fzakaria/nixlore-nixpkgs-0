From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers/scripts/update-typst-packages: detect imports in code mode
Date: Tue, 01 Dec 2026 21:08:55 +0000
Message-ID: <596281.patch.3cdde08b885f@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281/commits/3cdde08b885fa7123b82dc620218c78593adf86b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #507682

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I3b8dcbe0a1a1a5c34539b63ec59c499b6a6a6964
---
 maintainers/scripts/update-typst-packages.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
index 38be1cdc5dce..98300adbec4f 100755
--- a/maintainers/scripts/update-typst-packages.py
+++ b/maintainers/scripts/update-typst-packages.py
@@ -109,7 +109,7 @@ class TypstPackage:
                     deps.update(
                         set(
                             re.findall(
-                                r"^\s*#import\s+\"@preview/([\w|-]+):(\d+.\d+.\d+)\"",
+                                r"^\s*#?import\s+\"@preview/([\w|-]+):(\d+.\d+.\d+)\"",
                                 f.read(),
                                 re.MULTILINE,
                             )
