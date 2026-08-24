From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] papermc: 1.21.11-69: 26.2-116
Date: Mon, 24 Aug 2026 05:03:17 +0000
Message-ID: <555952.patch.1d6a32ffd4ba@nixpkgs.nixlore.dev>
In-Reply-To: <555952@nixpkgs.nixlore.dev>
References: <555952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555952/commits/1d6a32ffd4ba28e713c06952b35619a0e87d5480
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/update.py     |  22 +++--
 pkgs/games/papermc/versions.json | 156 +++++++++++++++++--------------
 2 files changed, 100 insertions(+), 78 deletions(-)

diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
index 7bfc8ee3a0b7..29daacab9b2e 100755
--- a/pkgs/games/papermc/update.py
+++ b/pkgs/games/papermc/update.py
@@ -27,7 +27,7 @@ class Version:
 
 
 class VersionManager:
-    def __init__(self, base_url: str = "https://api.papermc.io/v2/projects/paper"):
+    def __init__(self, base_url: str = "https://fill.papermc.io/v3/projects/paper"):
         self.versions: list[Version] = []
         self.base_url: str = base_url
 
@@ -46,8 +46,10 @@ class VersionManager:
             return
 
         # we only want versions that are no pre-releases
-        release_versions = filter(
-            lambda v_name: all(s not in v_name for s in ["pre", "rc"]), response.json()["versions"])
+        release_versions: list = []
+        for i in response.json()["versions"]:
+            release_versions += filter(
+                lambda v_name: all(s not in v_name for s in ["pre", "rc"]), response.json()["versions"][i])
 
         for version_name in release_versions:
 
@@ -77,16 +79,24 @@ class VersionManager:
                 return
 
             # the highest build in response.json()['builds']:
-            latest_build = response.json()['builds'][-1]
+            latest_build = response.json()['builds'][0]
             version.build_number = latest_build
 
     def generate_version_hashes(self):
         """
         Generate and set the hashes for all registered versions (versions will are downloaded to memory)
         """
-
         for version in self.versions:
-            url = f"{self.base_url}/versions/{version.name}/builds/{version.build_number}/downloads/paper-{version.full_name}.jar"
+            response = requests.get(f"{self.base_url}/versions/{version.name}/builds/{version.build_number}")
+
+            try:
+                response.raise_for_status()
+
+            except requests.exceptions.HTTPError as e:
+                print(e)
+                return
+
+            url = response.json()["downloads"]["server:default"]["url"]
             version.hash = self.download_and_generate_sha256_hash(url)
 
     def versions_to_json(self):
diff --git a/pkgs/games/papermc/versions.json b/pkgs/games/papermc/versions.json
index d184271e878a..2f0691cc6414 100644
--- a/pkgs/games/papermc/versions.json
+++ b/pkgs/games/papermc/versions.json
@@ -1,102 +1,114 @@
 {
-    "1.18": {
-        "hash": "sha256-PJlfINrk5OIdVVT6yVegqKXIW9W/NJFfrEtPFuDvEBs=",
-        "version": "1.18-66"
+    "26.2": {
+        "hash": "sha256-F+7nOLwPa3R2Rr5BmWcsTvyyCE79fikexSVKRdWuby4=",
+        "version": "26.2-116"
     },
-    "1.18.1": {
-        "hash": "sha256-qUkXpEcsLLyZB6FcZmu7eE+V7Ne1PHe8CP5xED5Uh/U=",
-        "version": "1.18.1-216"
+    "26.1.2": {
+        "hash": "sha256-HXCx2rnPSm3mFSCaU286RaIYYkAlPEKCE84hiKuV5fc=",
+        "version": "26.1.2-74"
     },
-    "1.18.2": {
-        "hash": "sha256-BXjxj01jK0lLRo7FaztBS1tW/qCH7n05z23N9MnQHwU=",
-        "version": "1.18.2-388"
+    "26.1.1": {
+        "hash": "sha256-Q9CO1Sx69On3J2kSJQGlwV+Zx6zgxCij7vBA/T9v28U=",
+        "version": "26.1.1-29"
     },
-    "1.19": {
-        "hash": "sha256-DTnKzFGneysHHhzoYvy/C0pL1mjMfosxNZjYT6Cfq6w=",
-        "version": "1.19-81"
+    "1.21.11": {
+        "hash": "sha256-X/70Ze7rXyo8I6JEGdl8Ua/X27SSP/Qt+aP1i7ocz7o=",
+        "version": "1.21.11-132"
     },
-    "1.19.1": {
-        "hash": "sha256-Wv4jofreksVHEk+odLx9kI+mdvSfCYefqHYiS2Lp1Rs=",
-        "version": "1.19.1-111"
+    "1.21.10": {
+        "hash": "sha256-FYcD91om+ELqZWs9xtdb89HsF2uXosNjhNC4Czhxr1M=",
+        "version": "1.21.10-130"
     },
-    "1.19.2": {
-        "hash": "sha256-LrXHRZ7JS83Fl+1xHVSaOrSw/aE+QSoHkqGgabWQOGQ=",
-        "version": "1.19.2-307"
+    "1.21.9": {
+        "hash": "sha256-rsAC53x1ZuSUlP3wVDC5YHj/0ddDDmUtTzOP75UeehA=",
+        "version": "1.21.9-59"
     },
-    "1.19.3": {
-        "hash": "sha256-MAfyxjjV8E7TK2raozBT/jY0zPp0NFyD0+pJgtONtdw=",
-        "version": "1.19.3-448"
+    "1.21.8": {
+        "hash": "sha256-jefFLDsCQDUD0W+sWAA/Hv733XoCVnhoQ5J/qS7lfx4=",
+        "version": "1.21.8-60"
     },
-    "1.19.4": {
-        "hash": "sha256-5YfXjLo+me+MS8JM8gzDvbvonjOwtXIHBEavTra+XM8=",
-        "version": "1.19.4-550"
+    "1.21.7": {
+        "hash": "sha256-g4OBiGmcsoN+VbiQ+xodOa0HEChe1jP7+fwU6fR84Hg=",
+        "version": "1.21.7-32"
     },
-    "1.20": {
-        "hash": "sha256-HkzPwFmfSR7m/uRFXTciMyrF14WE/M1Vy7O1HhFQRQU=",
-        "version": "1.20-17"
+    "1.21.6": {
+        "hash": "sha256-NeLfpms0kbnS8LsDNnn6WsoeH98JfnoGqAzor+2lwhQ=",
+        "version": "1.21.6-48"
     },
-    "1.20.1": {
-        "hash": "sha256-I0qbMgmBAMb8EWZk1k42zNtYtbZJrw+AvMywiwJV6uo=",
-        "version": "1.20.1-196"
+    "1.21.5": {
+        "hash": "sha256-KuauIq30F2mXRuD4n8LvbLbuBQpfZgjO5Y8FNdYLUJ4=",
+        "version": "1.21.5-114"
     },
-    "1.20.2": {
-        "hash": "sha256-ujQKg1rEC4Vjqn7aHNZHmhGnYjQJyJosNc2ddJDtF6c=",
-        "version": "1.20.2-318"
+    "1.21.4": {
+        "hash": "sha256-XuT1QvYooUxkRBCwjJTqQudy700p/pKXNja2gT1Or/w=",
+        "version": "1.21.4-232"
     },
-    "1.20.4": {
-        "hash": "sha256-yr7TrnfPVd66fH2HIryc/V6ZEgHCEWZfkmVhbZ/lx3s=",
-        "version": "1.20.4-499"
+    "1.21.3": {
+        "hash": "sha256-h+lz4dM46Gnn/bxLj63BV517sCRqDgz25XAKzmyLwX4=",
+        "version": "1.21.3-83"
     },
-    "1.20.5": {
-        "hash": "sha256-PNfaL435LggqUBo5xnSqs8A0Pt0Xm4b1usyuv8mXQTI=",
-        "version": "1.20.5-22"
+    "1.21.1": {
+        "hash": "sha256-Ob2MALnhjekdyr08w9z6UyhoWlO3GHovYygMIuLSh7k=",
+        "version": "1.21.1-133"
+    },
+    "1.21": {
+        "hash": "sha256-q5uxr8POppeKDAPOhEiqZU/oqcTd3zQefL2hsO2qc/U=",
+        "version": "1.21-130"
     },
     "1.20.6": {
         "hash": "sha256-SwEfWttfbHIAdoaiIxdPzoLzGutLNPr0ZSq8hAtH5kA=",
         "version": "1.20.6-151"
     },
-    "1.21": {
-        "hash": "sha256-q5uxr8POppeKDAPOhEiqZU/oqcTd3zQefL2hsO2qc/U=",
-        "version": "1.21-130"
+    "1.20.5": {
+        "hash": "sha256-PNfaL435LggqUBo5xnSqs8A0Pt0Xm4b1usyuv8mXQTI=",
+        "version": "1.20.5-22"
     },
-    "1.21.1": {
-        "hash": "sha256-Ob2MALnhjekdyr08w9z6UyhoWlO3GHovYygMIuLSh7k=",
-        "version": "1.21.1-133"
+    "1.20.4": {
+        "hash": "sha256-yr7TrnfPVd66fH2HIryc/V6ZEgHCEWZfkmVhbZ/lx3s=",
+        "version": "1.20.4-499"
     },
-    "1.21.3": {
-        "hash": "sha256-h+lz4dM46Gnn/bxLj63BV517sCRqDgz25XAKzmyLwX4=",
-        "version": "1.21.3-83"
+    "1.20.2": {
+        "hash": "sha256-ujQKg1rEC4Vjqn7aHNZHmhGnYjQJyJosNc2ddJDtF6c=",
+        "version": "1.20.2-318"
     },
-    "1.21.4": {
-        "hash": "sha256-XuT1QvYooUxkRBCwjJTqQudy700p/pKXNja2gT1Or/w=",
-        "version": "1.21.4-232"
+    "1.20.1": {
+        "hash": "sha256-I0qbMgmBAMb8EWZk1k42zNtYtbZJrw+AvMywiwJV6uo=",
+        "version": "1.20.1-196"
     },
-    "1.21.5": {
-        "hash": "sha256-KuauIq30F2mXRuD4n8LvbLbuBQpfZgjO5Y8FNdYLUJ4=",
-        "version": "1.21.5-114"
+    "1.20": {
+        "hash": "sha256-HkzPwFmfSR7m/uRFXTciMyrF14WE/M1Vy7O1HhFQRQU=",
+        "version": "1.20-17"
     },
-    "1.21.6": {
-        "hash": "sha256-NeLfpms0kbnS8LsDNnn6WsoeH98JfnoGqAzor+2lwhQ=",
-        "version": "1.21.6-48"
+    "1.19.4": {
+        "hash": "sha256-5YfXjLo+me+MS8JM8gzDvbvonjOwtXIHBEavTra+XM8=",
+        "version": "1.19.4-550"
     },
-    "1.21.7": {
-        "hash": "sha256-g4OBiGmcsoN+VbiQ+xodOa0HEChe1jP7+fwU6fR84Hg=",
-        "version": "1.21.7-32"
+    "1.19.3": {
+        "hash": "sha256-MAfyxjjV8E7TK2raozBT/jY0zPp0NFyD0+pJgtONtdw=",
+        "version": "1.19.3-448"
     },
-    "1.21.8": {
-        "hash": "sha256-jefFLDsCQDUD0W+sWAA/Hv733XoCVnhoQ5J/qS7lfx4=",
-        "version": "1.21.8-60"
+    "1.19.2": {
+        "hash": "sha256-LrXHRZ7JS83Fl+1xHVSaOrSw/aE+QSoHkqGgabWQOGQ=",
+        "version": "1.19.2-307"
     },
-    "1.21.9": {
-        "hash": "sha256-rsAC53x1ZuSUlP3wVDC5YHj/0ddDDmUtTzOP75UeehA=",
-        "version": "1.21.9-59"
+    "1.19.1": {
+        "hash": "sha256-Wv4jofreksVHEk+odLx9kI+mdvSfCYefqHYiS2Lp1Rs=",
+        "version": "1.19.1-111"
     },
-    "1.21.10": {
-        "hash": "sha256-dOOibDKgncuyE67CehB0Z3OeJ7EtvoKxo+ekt9BZxzA=",
-        "version": "1.21.10-129"
+    "1.19": {
+        "hash": "sha256-DTnKzFGneysHHhzoYvy/C0pL1mjMfosxNZjYT6Cfq6w=",
+        "version": "1.19-81"
     },
-    "1.21.11": {
-        "hash": "sha256-zzdPKvnXHfzHU0Pze3IqerywkcV0ExuV47E8b8LLj64=",
-        "version": "1.21.11-69"
+    "1.18.2": {
+        "hash": "sha256-BXjxj01jK0lLRo7FaztBS1tW/qCH7n05z23N9MnQHwU=",
+        "version": "1.18.2-388"
+    },
+    "1.18.1": {
+        "hash": "sha256-qUkXpEcsLLyZB6FcZmu7eE+V7Ne1PHe8CP5xED5Uh/U=",
+        "version": "1.18.1-216"
+    },
+    "1.18": {
+        "hash": "sha256-PJlfINrk5OIdVVT6yVegqKXIW9W/NJFfrEtPFuDvEBs=",
+        "version": "1.18-66"
     }
 }
