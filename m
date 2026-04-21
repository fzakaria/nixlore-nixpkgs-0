From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:13 +0000
Message-ID: <512046.patch.798e461b6149@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/798e461b61499208d111a353fe0949b7aedad9f8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-artist-tracks-count-distinct.patch    | 96 +++++++++++++++++--
 1 file changed, 87 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch b/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch
index 95532cc5da6b..44d1676d45d9 100644
--- a/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch
+++ b/pkgs/by-name/fu/funkwhale/fix-artist-tracks-count-distinct.patch
@@ -1,20 +1,98 @@
---- a/funkwhale_api/music/filters.py	2026-11-23 02:12:50.783486065 +0530
-+++ b/funkwhale_api/music/filters.py	2026-11-23 02:12:50.823675195 +0530
-@@ -226,7 +226,7 @@
+diff --git a/funkwhale_api/music/filters.py b/funkwhale_api/music/filters.py
+index 0b98219c3..a260c8032 100644
+--- a/funkwhale_api/music/filters.py
++++ b/funkwhale_api/music/filters.py
+@@ -224,9 +224,13 @@ class TrackFilter(
+         return queryset.playable_by(actor, value).distinct()
+ 
      def filter_artist(self, queryset, name, value):
-         return queryset.filter(
-             Q(artist_credit__artist=value) | Q(album__artist_credit__artist=value)
--        )
-+        ).distinct()
+-        return queryset.filter(
+-            Q(artist_credit__artist=value) | Q(album__artist_credit__artist=value)
++        track_credits = models.ArtistCredit.objects.filter(
++            tracks=OuterRef("pk"), artist=value
+         )
++        album_credits = models.ArtistCredit.objects.filter(
++            albums=OuterRef("album_id"), artist=value
++        )
++        return queryset.filter(Exists(track_credits) | Exists(album_credits))
  
      def filter_has_mbid(self, queryset, name, value):
          return queryset.filter(mbid__isnull=(not value))
-@@ -370,7 +370,7 @@
+@@ -370,7 +374,10 @@ class AlbumFilter(
          return queryset.filter(release_date__isnull=(not value))
  
      def filter_artist(self, queryset, name, value):
 -        return queryset.filter(artist_credit__artist=value)
-+        return queryset.filter(artist_credit__artist=value).distinct()
++        album_credits = models.ArtistCredit.objects.filter(
++            albums=OuterRef("pk"), artist=value
++        )
++        return queryset.filter(Exists(album_credits))
  
      def filter_content_category(self, queryset, name, value):
          exists = models.ArtistCredit.objects.filter(
+diff --git a/tests/music/test_filters.py b/tests/music/test_filters.py
+index 6de48dc6a..2dfa1685a 100644
+--- a/tests/music/test_filters.py
++++ b/tests/music/test_filters.py
+@@ -261,6 +261,61 @@ def test_track_filter_artist_includes_album_artist(
+     assert filterset.qs == [track2, track1]
+ 
+ 
++def test_track_filter_artist_no_duplicates(factories, mocker, anonymous_user):
++    artist = factories["music.Artist"]()
++    credit1 = factories["music.ArtistCredit"](artist=artist)
++    credit2 = factories["music.ArtistCredit"]()
++    album = factories["music.Album"]()
++    album.artist_credit.set([credit1])
++
++    # track with artist credited on both track and album
++    track1 = factories["music.Track"](album=album)
++    track1.artist_credit.set([credit1, credit2])
++
++    # standalone track without album
++    track2 = factories["music.Track"](album=None)
++    track2.artist_credit.set([credit1])
++
++    # track with artist only on album
++    track3 = factories["music.Track"](album=album)
++    track3.artist_credit.set([credit2])
++
++    # unrelated track
++    factories["music.Track"]()
++
++    qs = models.Track.objects.all().order_by("id")
++    filterset = filters.TrackFilter(
++        {"artist": artist.pk},
++        request=mocker.Mock(user=anonymous_user),
++        queryset=qs,
++    )
++
++    result = list(filterset.qs)
++    assert len(result) == 3
++    assert set(result) == {track1, track2, track3}
++
++
++def test_album_filter_artist_no_duplicates(factories, mocker, anonymous_user):
++    artist = factories["music.Artist"]()
++    credit1 = factories["music.ArtistCredit"](artist=artist)
++    credit2 = factories["music.ArtistCredit"]()
++
++    album1 = factories["music.Album"]()
++    album1.artist_credit.set([credit1, credit2])
++
++    factories["music.Album"]()
++
++    qs = models.Album.objects.all().order_by("id")
++    filterset = filters.AlbumFilter(
++        {"artist": artist.pk},
++        request=mocker.Mock(user=anonymous_user),
++        queryset=qs,
++    )
++
++    result = list(filterset.qs)
++    assert result == [album1]
++
++
+ @pytest.mark.parametrize(
+     "factory_name, filterset_class",
+     [
