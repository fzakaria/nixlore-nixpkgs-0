From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncall: drop
Date: Thu, 02 Oct 2025 00:47:07 +0000
Message-ID: <447864.patch.9329f75aa912@nixpkgs.nixlore.dev>
In-Reply-To: <447864@nixpkgs.nixlore.dev>
References: <447864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447864/commits/9329f75aa91299620b4621f8cbdd0cd7257b66b8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/sy/syncall/package.nix | 77 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/sy/syncall/package.nix

diff --git a/pkgs/by-name/sy/syncall/package.nix b/pkgs/by-name/sy/syncall/package.nix
deleted file mode 100644
index 9cfcd9599b05..000000000000
--- a/pkgs/by-name/sy/syncall/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "syncall";
-  version = "1.8.5";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "bergercookie";
-    repo = "syncall";
-    rev = "v${version}";
-    hash = "sha256-f9WVZ1gpVG0wvIqoAkeaYBE4QsGXSqrYS4KyHy6S+0Q=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-    --replace-fail 'loguru = "^0.5.3"' 'loguru = "^0.7"' \
-    --replace-fail 'PyYAML = "~5.3.1"' 'PyYAML = "^6.0"' \
-    --replace-fail 'bidict = "^0.21.2"' 'bidict = "^0.23"' \
-    --replace-fail 'typing = "^3.7.4"' '''
-  '';
-
-  nativeBuildInputs = [
-    python3.pkgs.poetry-core
-    python3.pkgs.poetry-dynamic-versioning
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    bidict
-    bubop
-    click
-    item-synchronizer
-    loguru
-    python-dateutil
-    pyyaml
-    rfc3339
-    typing
-
-    # asana optional-dep
-    asana
-    # caldav optional-dep
-    caldav
-    icalendar
-    # fs optional-dep
-    xattr
-    # gkeep optional-dep
-    # gkeepapi is unavailable in nixpkgs
-    # google optional-dep
-    google-api-python-client
-    google-auth-oauthlib
-    # notion optional-dep
-    # FIXME: notion-client -- broken, doesn't build.
-    # taskwarrior optional-dep
-    taskw-ng
-  ];
-
-  postInstall = ''
-    # We do not support gkeep
-    rm $out/bin/tw_gkeep_sync
-  '';
-
-  pythonImportsCheck = [ "syncall" ];
-
-  meta = with lib; {
-    description = "Bi-directional synchronization between services such as Taskwarrior, Google Calendar, Notion, Asana, and more";
-    homepage = "https://github.com/bergercookie/syncall";
-    license = licenses.mit;
-    maintainers = with maintainers; [ raitobezarius ];
-    # Upstream issue making it practically unusable:
-    # https://github.com/bergercookie/syncall/issues/99
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..0bdbfeda8d6d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2449,6 +2449,7 @@ mapAliases {
   symbiyosys = sby; # Added 2024-08-18
   syn2mas = throw "'syn2mas' has been removed. It has been integrated into the main matrix-authentication-service CLI as a subcommand: 'mas-cli syn2mas'."; # Added 2025-07-07
   sync = taler-sync; # Added 2024-09-04
+  syncall = "'syncall' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   syncthing-cli = throw "'syncthing-cli' has been renamed to/replaced by 'syncthing'"; # Converted to throw 2024-10-17
   syncthingtray-qt6 = syncthingtray; # Added 2024-03-06
   syncthing-tray = throw "syncthing-tray has been removed because it is broken and unmaintained"; # Added 2025-05-18
