From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dispatcharr: init at 0.20.2
Date: Thu, 05 Mar 2026 22:35:11 +0000
Message-ID: <497011.patch.15c059c0a2fa@nixpkgs.nixlore.dev>
In-Reply-To: <497011@nixpkgs.nixlore.dev>
References: <497011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497011/commits/15c059c0a2fa3c04d469bc85ee067ab50f165d8d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dispatcharr/package.nix | 84 +++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/di/dispatcharr/package.nix

diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
new file mode 100644
index 000000000000..ac92953c54b9
--- /dev/null
+++ b/pkgs/by-name/di/dispatcharr/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  writeText,
+  fetchFromGitHub,
+  nixosTests,
+  python3,
+  streamlink,
+}:
+let
+  py = python3.override {
+    self = py;
+    packageOverrides = final: prev: {
+      django = prev.django_5;
+    };
+  };
+in
+py.pkgs.buildPythonApplication rec {
+  pname = "dispatcharr";
+  version = "0.20.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dispatcharr";
+    repo = "Dispatcharr";
+    tag = "v${version}";
+    sha256 = "sha256-ZK65rJYgAyzS1lQdzlxrw31qfsjxcDi8xuDr+JWVlhw=";
+  };
+
+  build-system = with py.pkgs; [ hatchling ];
+
+  dependencies = with py.pkgs; [
+    celery
+    channels
+    channels-redis
+    daphne
+    django-celery-beat
+    django-cors-headers
+    django-filter
+    django
+    djangorestframework-simplejwt
+    djangorestframework
+    drf-spectacular
+    gevent
+    lxml
+    m3u8
+    pillow
+    psutil
+    psycopg2-binary
+    python-vlc
+    pytz
+    rapidfuzz
+    regex
+    requests
+    sentence-transformers
+    streamlink
+    torch
+    tzlocal
+    yt-dlp
+  ];
+
+  pythonRelaxDeps = [
+    "psutil"
+    "torch"
+  ];
+  pythonRemoveDeps = [
+    "uwsgi" # only needed to launch app
+  ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) dispatcharr; # TODO
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/Dispatcharr/Dispatcharr";
+    description = "Your Ultimate IPTV & Stream Management Companion";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [
+      diogotcorreia
+    ];
+    platforms = py.meta.platforms;
+  };
+}
