From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchItchIo: fix zero price games
Date: Wed, 01 Apr 2026 03:34:05 +0000
Message-ID: <505540.patch.5b897139fcc3@nixpkgs.nixlore.dev>
In-Reply-To: <505540@nixpkgs.nixlore.dev>
References: <505540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505540/commits/5b897139fcc324ccae3596bf4d3dccfc601e6118
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchitchio/fetchitchio.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchitchio/fetchitchio.py b/pkgs/build-support/fetchitchio/fetchitchio.py
index 4d1132c4fe7f..0b7ffa3b6333 100644
--- a/pkgs/build-support/fetchitchio/fetchitchio.py
+++ b/pkgs/build-support/fetchitchio/fetchitchio.py
@@ -39,7 +39,7 @@ def urlopen(url_or_request):
 with urlopen(f'{GAME_URL}/data.json') as response:
     data = json.load(response)
     GAME_ID = data['id']
-    IS_FREE = 'price' not in data
+    IS_FREE = 'price' not in data or data['price'] == '$0.00'
 
 def api(path, params={}, download=False):
     url = f'{ENDPOINT}{path}?{urllib.parse.urlencode({'api_key': API_KEY, **params})}'
