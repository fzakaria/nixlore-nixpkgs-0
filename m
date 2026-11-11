From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.icalevents: fix tests with icalendar 7.3.0
Date: Wed, 11 Nov 2026 00:43:22 +0000
Message-ID: <586503.patch.06231d4ed388@nixpkgs.nixlore.dev>
In-Reply-To: <586503@nixpkgs.nixlore.dev>
References: <586503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586503/commits/06231d4ed388ff4247483b8117f8e02b8b8a9724
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 pkgs/development/python-modules/icalevents/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
index f26e6a60856b..073ed071d9f7 100644
--- a/pkgs/development/python-modules/icalevents/default.nix
+++ b/pkgs/development/python-modules/icalevents/default.nix
@@ -23,6 +23,16 @@ buildPythonPackage rec {
     hash = "sha256-QDqmcZY/UANVKRjk1ZFEFHgrjtD+hXE4qd3tX64sE7c=";
   };
 
+  postPatch = ''
+    # icalendar 7.3 stores unrecognized X- properties as vUnknown, which no
+    # longer subclasses vText. The property value is unchanged.
+    # https://github.com/collective/icalendar/blob/v7.3.0/src/icalendar/prop/unknown.py
+    substituteInPlace test/test_icalevents.py \
+      --replace-fail "from icalendar.prop import vText" "from icalendar.prop import vUnknown" \
+      --replace-fail 'assertIsInstance(event.component["X-MICROSOFT-CDO-BUSYSTATUS"], vText)' \
+      'assertIsInstance(event.component["X-MICROSOFT-CDO-BUSYSTATUS"], vUnknown)'
+  '';
+
   build-system = [
     poetry-core
   ];
