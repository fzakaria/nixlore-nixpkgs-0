From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerdns-admin: fix patch
Date: Sat, 04 Oct 2025 07:13:52 +0000
Message-ID: <448461.patch.4e0f55491dd9@nixpkgs.nixlore.dev>
In-Reply-To: <448461@nixpkgs.nixlore.dev>
References: <448461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448461/commits/4e0f55491dd9e62fcc25fc0997b3a480b29adce7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...Fix-app-context-and-register-modules.patch | 58 +++++++++++++++++++
 ...005-Use-app-context-to-create-routes.patch | 27 ---------
 .../po/powerdns-admin/0006-Fix-regex.patch    | 46 +++++++++++++++
 ...006-Register-modules-before-starting.patch | 27 ---------
 pkgs/by-name/po/powerdns-admin/package.nix    | 13 ++---
 5 files changed, 110 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/po/powerdns-admin/0005-Fix-app-context-and-register-modules.patch
 delete mode 100644 pkgs/by-name/po/powerdns-admin/0005-Use-app-context-to-create-routes.patch
 create mode 100644 pkgs/by-name/po/powerdns-admin/0006-Fix-regex.patch
 delete mode 100644 pkgs/by-name/po/powerdns-admin/0006-Register-modules-before-starting.patch

diff --git a/pkgs/by-name/po/powerdns-admin/0005-Fix-app-context-and-register-modules.patch b/pkgs/by-name/po/powerdns-admin/0005-Fix-app-context-and-register-modules.patch
new file mode 100644
index 000000000000..3004134a0ac4
--- /dev/null
+++ b/pkgs/by-name/po/powerdns-admin/0005-Fix-app-context-and-register-modules.patch
@@ -0,0 +1,58 @@
+diff --git a/powerdnsadmin/__init__.py b/powerdnsadmin/__init__.py
+index 660f96b..4d45c36 100755
+--- a/powerdnsadmin/__init__.py
++++ b/powerdnsadmin/__init__.py
+@@ -72,10 +72,16 @@ def create_app(config=None):
+     # SMTP
+     app.mail = Mail(app)
+ 
++    from powerdnsadmin.routes.index import register_modules
++
+     # Load app's components
+     assets.init_app(app)
+     models.init_app(app)
+-    routes.init_app(app)
++
++    with app.app_context():
++        register_modules()
++        routes.init_app(app)
++
+     services.init_app(app)
+ 
+     # Register filters
+diff --git a/powerdnsadmin/routes/index.py b/powerdnsadmin/routes/index.py
+index 0918261..870d824 100644
+--- a/powerdnsadmin/routes/index.py
++++ b/powerdnsadmin/routes/index.py
+@@ -52,11 +52,16 @@ def register_modules():
+     global azure
+     global oidc
+     global saml
+-    google = google_oauth()
+-    github = github_oauth()
+-    azure = azure_oauth()
+-    oidc = oidc_oauth()
+-    saml = SAML()
++
++    try:
++        google = google_oauth()
++        github = github_oauth()
++        azure = azure_oauth()
++        oidc = oidc_oauth()
++        saml = SAML()
++    except Exception:
++        # Database not ready yet, will initialize on first request
++        pass
+ 
+ 
+ @index_bp.before_request
+@@ -65,6 +70,9 @@ def before_request():
+     g.user = current_user
+     login_manager.anonymous_user = Anonymous
+ 
++    if google is None:
++        register_modules()
++
+     # Check site is in maintenance mode
+     maintenance = Setting().get('maintenance')
+     if maintenance and current_user.is_authenticated and current_user.role.name not in [
diff --git a/pkgs/by-name/po/powerdns-admin/0005-Use-app-context-to-create-routes.patch b/pkgs/by-name/po/powerdns-admin/0005-Use-app-context-to-create-routes.patch
deleted file mode 100644
index b6931c25d546..000000000000
--- a/pkgs/by-name/po/powerdns-admin/0005-Use-app-context-to-create-routes.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 3eb1a408758b68543c73d5214b467c2905fbea2a Mon Sep 17 00:00:00 2001
-From: Flakebi <flakebi@t-online.de>
-Date: Sat, 2 Dec 2023 16:32:36 +0100
-Subject: [PATCH 5/6] Use app context to create routes
-
-Routes creates session database tables, so it needs a context.
----
- powerdnsadmin/__init__.py | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/powerdnsadmin/__init__.py b/powerdnsadmin/__init__.py
-index 653af33..bc6f7df 100755
---- a/powerdnsadmin/__init__.py
-+++ b/powerdnsadmin/__init__.py
-@@ -73,7 +73,8 @@ def create_app(config=None):
-     # Load app's components
-     assets.init_app(app)
-     models.init_app(app)
--    routes.init_app(app)
-+    with app.app_context():
-+        routes.init_app(app)
-     services.init_app(app)
- 
-     # Register filters
--- 
-2.42.0
-
diff --git a/pkgs/by-name/po/powerdns-admin/0006-Fix-regex.patch b/pkgs/by-name/po/powerdns-admin/0006-Fix-regex.patch
new file mode 100644
index 000000000000..2906d3709b04
--- /dev/null
+++ b/pkgs/by-name/po/powerdns-admin/0006-Fix-regex.patch
@@ -0,0 +1,46 @@
+diff --git a/powerdnsadmin/lib/utils.py b/powerdnsadmin/lib/utils.py
+index f8cc997..0de4c5c 100644
+--- a/powerdnsadmin/lib/utils.py
++++ b/powerdnsadmin/lib/utils.py
+@@ -121,7 +121,7 @@ def display_record_name(data):
+     if record_name == domain_name:
+         return '@'
+     else:
+-        return re.sub('\.{}$'.format(domain_name), '', record_name)
++        return re.sub(r'\.{}$'.format(domain_name), '', record_name)
+ 
+ 
+ def display_master_name(data):
+diff --git a/powerdnsadmin/models/domain.py b/powerdnsadmin/models/domain.py
+index f0b9a30..84c6d1b 100644
+--- a/powerdnsadmin/models/domain.py
++++ b/powerdnsadmin/models/domain.py
+@@ -482,24 +482,24 @@ class Domain(db.Model):
+         if re.search('ip6.arpa', reverse_host_address):
+             for i in range(1, 32, 1):
+                 address = re.search(
+-                    '((([a-f0-9]\.){' + str(i) + '})(?P<ipname>.+6.arpa)\.?)',
++                    r'((([a-f0-9]\.){' + str(i) + r'})(?P<ipname>.+6\.arpa)\.?)',
+                     reverse_host_address)
+                 if None != self.get_id_by_name(address.group('ipname')):
+                     c = i
+                     break
+             return re.search(
+-                '((([a-f0-9]\.){' + str(c) + '})(?P<ipname>.+6.arpa)\.?)',
++                r'((([a-f0-9]\.){' + str(c) + r'})(?P<ipname>.+6\.arpa)\.?)',
+                 reverse_host_address).group('ipname')
+         else:
+             for i in range(1, 4, 1):
+                 address = re.search(
+-                    '((([0-9]+\.){' + str(i) + '})(?P<ipname>.+r.arpa)\.?)',
++                    r'((([0-9]+\.){' + str(i) + r'})(?P<ipname>.+r\.arpa)\.?)',
+                     reverse_host_address)
+                 if None != self.get_id_by_name(address.group('ipname')):
+                     c = i
+                     break
+             return re.search(
+-                '((([0-9]+\.){' + str(c) + '})(?P<ipname>.+r.arpa)\.?)',
++                r'((([0-9]+\.){' + str(c) + r'})(?P<ipname>.+r\.arpa)\.?)',
+                 reverse_host_address).group('ipname')
+ 
+     def delete(self, domain_name):
diff --git a/pkgs/by-name/po/powerdns-admin/0006-Register-modules-before-starting.patch b/pkgs/by-name/po/powerdns-admin/0006-Register-modules-before-starting.patch
deleted file mode 100644
index dd552cc28403..000000000000
--- a/pkgs/by-name/po/powerdns-admin/0006-Register-modules-before-starting.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 86dcc9f308d2ca65704953f1ff9fe043d743e536 Mon Sep 17 00:00:00 2001
-From: Flakebi <flakebi@t-online.de>
-Date: Sat, 2 Dec 2023 16:33:45 +0100
-Subject: [PATCH 6/6] Register modules before starting
-
-Fixes flask 2.3: 'Blueprint' object has no attribute 'before_app_first_request'
----
- run.py | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/run.py b/run.py
-index 5ffcde3..52e719d 100755
---- a/run.py
-+++ b/run.py
-@@ -1,6 +1,9 @@
- #!/usr/bin/env python3
- from powerdnsadmin import create_app
-+from .powerdnsadmin.routes.index import register_modules
- 
- if __name__ == '__main__':
-     app = create_app()
-+    with app.app_context():
-+        register_modules()
-     app.run(debug=True, host=app.config.get('BIND_ADDRESS', '127.0.0.1'), port=app.config.get('PORT', '9191'))
--- 
-2.42.0
-
diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index d7dc896400e6..ad085252faba 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -15,7 +15,7 @@ let
   src = fetchFromGitHub {
     owner = "PowerDNS-Admin";
     repo = "PowerDNS-Admin";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-q9mt8wjSNFb452Xsg+qhNOWa03KJkYVGAeCWVSzZCyk=";
   };
 
@@ -67,7 +67,6 @@ let
     zipp
     zxcvbn
     standard-imghdr
-
   ];
 
   all_patches = [
@@ -132,8 +131,8 @@ stdenv.mkDerivation {
   patches = all_patches ++ [
     ./0003-Fix-flask-migrate-4.0-compatibility.patch
     ./0004-Fix-flask-session-and-powerdns-admin-compatibility.patch
-    ./0005-Use-app-context-to-create-routes.patch
-    ./0006-Register-modules-before-starting.patch
+    ./0005-Fix-app-context-and-register-modules.patch
+    ./0006-Fix-regex.patch
   ];
 
   postPatch = ''
@@ -167,12 +166,12 @@ stdenv.mkDerivation {
     tests = nixosTests.powerdns-admin;
   };
 
-  meta = with lib; {
+  meta = {
     description = "PowerDNS web interface with advanced features";
     mainProgram = "powerdns-admin";
     homepage = "https://github.com/PowerDNS-Admin/PowerDNS-Admin";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       Flakebi
       zhaofengli
     ];
