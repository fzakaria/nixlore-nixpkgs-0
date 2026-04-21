From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] fixup! funkwhale: fix runtime errors
Date: Tue, 21 Apr 2026 10:18:07 +0000
Message-ID: <512046.patch.8e6c5cee54e6@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/8e6c5cee54e6555a1ea8f8034cd1f34fc375d706
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-artist-tracks-count-distinct.patch    | 20 +++++++++++++++++++
 pkgs/by-name/fu/funkwhale/package.nix         |  3 +++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch

diff --git a/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch b/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch
new file mode 100644
index 000000000000..95532cc5da6b
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch
@@ -0,0 +1,20 @@
+--- a/funkwhale_api/music/filters.py	2026-11-23 02:12:50.783486065 +0530
++++ b/funkwhale_api/music/filters.py	2026-11-23 02:12:50.823675195 +0530
+@@ -226,7 +226,7 @@
+     def filter_artist(self, queryset, name, value):
+         return queryset.filter(
+             Q(artist_credit__artist=value) | Q(album__artist_credit__artist=value)
+-        )
++        ).distinct()
+ 
+     def filter_has_mbid(self, queryset, name, value):
+         return queryset.filter(mbid__isnull=(not value))
+@@ -370,7 +370,7 @@
+         return queryset.filter(release_date__isnull=(not value))
+ 
+     def filter_artist(self, queryset, name, value):
+-        return queryset.filter(artist_credit__artist=value)
++        return queryset.filter(artist_credit__artist=value).distinct()
+ 
+     def filter_content_category(self, queryset, name, value):
+         exists = models.ArtistCredit.objects.filter(
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index b53def8c8da8..2a8a95fe152e 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -61,6 +61,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
     # prevent idle WebSocket disconnects under redis-py >= 8.0 default socket timeout
     ./channels-redis-timeout.patch
+
+    # prevent duplicate tracks when filtering by artist on M2M relations
+    ./fix-artist-tracks-count-distinct.patch
   ];
 
   build-system = with python3.pkgs; [
