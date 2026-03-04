From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] racket{,-minimal}: fix updater
Date: Wed, 04 Mar 2026 08:20:29 +0000
Message-ID: <496512.patch.92db35e4275c@nixpkgs.nixlore.dev>
In-Reply-To: <496512@nixpkgs.nixlore.dev>
References: <496512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496512/commits/92db35e4275c2d565161ecb9c4ff5470ce4d0ef0
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/racket/update.py b/pkgs/by-name/ra/racket/update.py
index 284c77bce1d6..5990cc96e9f8 100755
--- a/pkgs/by-name/ra/racket/update.py
+++ b/pkgs/by-name/ra/racket/update.py
@@ -49,7 +49,7 @@ down_page_path = homepage.find(
 down_page = BeautifulSoup(requests.get(SITE + "/" + down_page_path).text, "html.parser")
 down_table = down_page.find(class_="download-table")
 
-full = find_info(down_table, "Racket", "Unix")
+full = find_info(down_table, "Racket", "All Platforms")
 minimal = find_info(down_table, "Minimal Racket", "All Platforms")
 
 with open(MANIFEST_FILENAME, "w", encoding="utf-8") as f:
