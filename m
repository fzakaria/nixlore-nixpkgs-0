From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quodlibet: disable known flaky test
Date: Thu, 30 Oct 2025 01:05:11 +0000
Message-ID: <456864.patch.3083e3b442c0@nixpkgs.nixlore.dev>
In-Reply-To: <456864@nixpkgs.nixlore.dev>
References: <456864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456864/commits/3083e3b442c0dc27af2a6bb1c77941e71c17362a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 8d6518a1e323..b26ed41e1d67 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -148,6 +148,8 @@ python3.pkgs.buildPythonApplication rec {
     "--deselect=tests/test_browsers_iradio.py::TInternetRadio::test_click_add_station"
     # upstream does actually not enforce source code linting
     "--ignore=tests/quality"
+    # marked as flaky, breaks in sandbox
+    "--deselect=tests/test_library_file.py::TWatchedFileLibrary::test_watched_adding"
   ]
   ++ lib.optionals (withXineBackend || !withGstPlugins) [
     "--ignore=tests/plugin/test_replaygain.py"
