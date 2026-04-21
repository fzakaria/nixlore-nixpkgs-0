From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:18 +0000
Message-ID: <512046.patch.6dd42634dc76@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/6dd42634dc76615eb0279d258904352b457ddf6b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/funkwhale/domain-factory-unique.patch        | 13 +++++++++++++
 .../fu/funkwhale/federation-json-decode.patch       | 13 +++++++++++++
 pkgs/by-name/fu/funkwhale/package.nix               |  8 +++++++-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fu/funkwhale/domain-factory-unique.patch
 create mode 100644 pkgs/by-name/fu/funkwhale/federation-json-decode.patch

diff --git a/pkgs/by-name/fu/funkwhale/domain-factory-unique.patch b/pkgs/by-name/fu/funkwhale/domain-factory-unique.patch
new file mode 100644
index 000000000000..205a66d430c9
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/domain-factory-unique.patch
@@ -0,0 +1,13 @@
+diff --git a/funkwhale_api/federation/factories.py b/funkwhale_api/federation/factories.py
+index 4879ab2a4..4bc2821f7 100644
+--- a/funkwhale_api/federation/factories.py
++++ b/funkwhale_api/federation/factories.py
+@@ -68,7 +68,7 @@ def create_user(actor):
+ 
+ @registry.register
+ class DomainFactory(NoUpdateOnCreate, factory.django.DjangoModelFactory):
+-    name = factory.Faker("domain_name")
++    name = factory.Sequence(lambda n: f"domain{n}.test")
+     nodeinfo_fetch_date = factory.LazyFunction(lambda: timezone.now())
+     allowed = None
+     reachable = True
diff --git a/pkgs/by-name/fu/funkwhale/federation-json-decode.patch b/pkgs/by-name/fu/funkwhale/federation-json-decode.patch
new file mode 100644
index 000000000000..61f161573333
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/federation-json-decode.patch
@@ -0,0 +1,13 @@
+diff --git a/funkwhale_api/federation/tasks.py b/funkwhale_api/federation/tasks.py
+index 22af011fe..67e28b955 100644
+--- a/funkwhale_api/federation/tasks.py
++++ b/funkwhale_api/federation/tasks.py
+@@ -515,7 +515,7 @@ def fetch(fetch_obj, alternate_depth=0):
+ 
+     try:
+         payload = response.json()
+-    except json.decoder.JSONDecodeError:
++    except (json.decoder.JSONDecodeError, requests.exceptions.JSONDecodeError):
+         # we attempt to extract a <link rel=alternate> that points
+         # to an activity pub resource, if possible, and retry with this URL.
+         # Capped to avoid recursing forever against a server whose alternate
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 081ea941ceea..1f9ae470d2f1 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -75,6 +75,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
     # normalize audio/x-flac to audio/flac for native browser playback
     ./normalize-flac-mimetype.patch
+
+    # handle requests.exceptions.JSONDecodeError when parsing responses
+    ./federation-json-decode.patch
+
+    # ensure DomainFactory generates unique domain names for primary key
+    ./domain-factory-unique.patch
   ];
 
   build-system = with python3.pkgs; [
@@ -196,7 +202,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       export CACHE_URL="redis://127.0.0.1:$redisTestPort/0"
 
       python -m django migrate --no-input
-      python -m pytest tests/music tests/subsonic
+      python -m pytest tests
     )
 
     runHook postCheck
