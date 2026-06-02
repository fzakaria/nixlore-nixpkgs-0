From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.graphite-web: fix test in Django 5
Date: Tue, 02 Jun 2026 23:51:17 +0000
Message-ID: <527340.patch.0cc51be2414f@nixpkgs.nixlore.dev>
In-Reply-To: <527340@nixpkgs.nixlore.dev>
References: <527340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340/commits/0cc51be2414f75a67d920a5c22d4b6e8a069a943
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 .../python-modules/graphite-web/default.nix         |  6 ++++++
 .../epoch-django5-localize-via-pytz.patch           | 13 +++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/graphite-web/epoch-django5-localize-via-pytz.patch

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 37cba6e8e250..654b3fe7126e 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -4,6 +4,7 @@
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -44,6 +45,11 @@ buildPythonPackage {
     hash = "sha256-2C5iWn5/BoX0OPT/UQO94V1oZ/xiRzgoipp0551dnpM=";
   };
 
+  patches = [
+    # https://github.com/graphite-project/graphite-web/pull/2914
+    ./epoch-django5-localize-via-pytz.patch
+  ];
+
   postPatch = ''
     substituteInPlace webapp/graphite/settings.py \
       --replace-fail \
diff --git a/pkgs/development/python-modules/graphite-web/epoch-django5-localize-via-pytz.patch b/pkgs/development/python-modules/graphite-web/epoch-django5-localize-via-pytz.patch
new file mode 100644
index 000000000000..a58abbd376d9
--- /dev/null
+++ b/pkgs/development/python-modules/graphite-web/epoch-django5-localize-via-pytz.patch
@@ -0,0 +1,13 @@
+diff --git a/webapp/graphite/util.py b/webapp/graphite/util.py
+index bb46fa16c..7152cb765 100644
+--- a/webapp/graphite/util.py
++++ b/webapp/graphite/util.py
+@@ -59,7 +59,7 @@ def epoch(dt):
+   if not dt.tzinfo:
+     tb = traceback.extract_stack(None, 2)
+     log.warning('epoch() called with non-timezone-aware datetime in %s at %s:%d' % (tb[0][2], tb[0][0], tb[0][1]))
+-    return calendar.timegm(make_aware(dt, pytz.timezone(settings.TIME_ZONE)).astimezone(pytz.utc).timetuple())
++    return calendar.timegm(pytz.timezone(settings.TIME_ZONE).localize(dt, is_dst=None).astimezone(pytz.utc).timetuple())
+   return calendar.timegm(dt.astimezone(pytz.utc).timetuple())
+ 
+ 
