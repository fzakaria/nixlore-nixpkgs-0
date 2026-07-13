From: "Erik Kunze" <eku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypiLegacy: strip whitespace from filenames
Date: Mon, 13 Jul 2026 08:19:35 +0000
Message-ID: <541353.patch.0b9813724375@nixpkgs.nixlore.dev>
In-Reply-To: <541353@nixpkgs.nixlore.dev>
References: <541353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541353/commits/0b98137243754873fd4114df481defd76f262300
X-GitHub-Login: eku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some repositories (Nexus) prettify their index, so strip any whitespace
from name to work around it.
---
 pkgs/build-support/fetchpypilegacy/fetch-legacy.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpypilegacy/fetch-legacy.py b/pkgs/build-support/fetchpypilegacy/fetch-legacy.py
index e031f244a771..c0899d430da0 100644
--- a/pkgs/build-support/fetchpypilegacy/fetch-legacy.py
+++ b/pkgs/build-support/fetchpypilegacy/fetch-legacy.py
@@ -41,7 +41,7 @@ class Pep503(HTMLParser):
             if not self.name:
                 raise ValueError("Name not set")
 
-            self.sources[self.name] = self.url
+            self.sources[self.name.strip()] = self.url
         self.url = None
 
 
