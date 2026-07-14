From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powerdns-admin: fix oidc auth
Date: Tue, 14 Jul 2026 22:23:04 +0000
Message-ID: <541969.patch.ca53f0727b28@nixpkgs.nixlore.dev>
In-Reply-To: <541969@nixpkgs.nixlore.dev>
References: <541969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541969/commits/ca53f0727b28f293590dc9084a1255a8c0d46db4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ec599d5f10a41bae9757961c51253cea121a4dd)
---
 .../po/powerdns-admin/0007-Fix-oidc.patch     | 48 +++++++++++++++++++
 pkgs/by-name/po/powerdns-admin/package.nix    |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch

diff --git a/pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch b/pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch
new file mode 100644
index 000000000000..39623650cd9d
--- /dev/null
+++ b/pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch
@@ -0,0 +1,48 @@
+diff --git a/powerdnsadmin/routes/index.py b/powerdnsadmin/routes/index.py
+index 23d88bb..edfab3f 100644
+--- a/powerdnsadmin/routes/index.py
++++ b/powerdnsadmin/routes/index.py
+@@ -392,11 +392,38 @@ def login():
+         return authenticate_user(user, 'Azure OAuth')
+ 
+     if 'oidc_token' in session:
+-        user_data = json.loads(oidc.get('userinfo').text)
+-        oidc_username = user_data[Setting().get('oidc_oauth_username')]
+-        oidc_first_name = user_data[Setting().get('oidc_oauth_firstname')]
+-        oidc_last_name = user_data[Setting().get('oidc_oauth_last_name')]
+-        oidc_email = user_data[Setting().get('oidc_oauth_email')]
++        try:
++            oidc_metadata = oidc.load_server_metadata()
++        except Exception as e:
++            current_app.logger.warning(
++                'OIDC: unable to load server metadata ({}); '
++                'falling back to relative userinfo endpoint'.format(e))
++            oidc_metadata = {}
++
++        userinfo_endpoint = oidc_metadata.get('userinfo_endpoint')
++        try:
++            if userinfo_endpoint:
++                userinfo_resp = oidc.get(userinfo_endpoint, timeout=15)
++            else:
++                userinfo_resp = oidc.get('userinfo', timeout=15)
++            userinfo_resp.raise_for_status()
++            user_data = userinfo_resp.json()
++        except Exception as e:
++            current_app.logger.error('OIDC: failed to fetch userinfo: {}'.format(e))
++            session.pop('oidc_token', None)
++            return redirect(url_for('index.login'))
++
++        oidc_username = user_data.get(Setting().get('oidc_oauth_username'))
++        oidc_first_name = user_data.get(Setting().get('oidc_oauth_firstname'), '')
++        oidc_last_name = user_data.get(Setting().get('oidc_oauth_last_name'), '')
++        oidc_email = user_data.get(Setting().get('oidc_oauth_email'), '')
++
++        if not oidc_username:
++            current_app.logger.error(
++                'OIDC: username claim "{}" not present in userinfo'.format(
++                    Setting().get('oidc_oauth_username')))
++            session.pop('oidc_token', None)
++            return redirect(url_for('index.login'))
+ 
+         user = User.query.filter_by(username=oidc_username).first()
+         if not user:
diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index 8fed4e899f41..424fc71278cd 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -133,6 +133,7 @@ stdenv.mkDerivation {
     ./0004-Fix-flask-session-and-powerdns-admin-compatibility.patch
     ./0005-Fix-app-context-and-register-modules.patch
     ./0006-Fix-regex.patch
+    ./0007-Fix-oidc.patch
     ./0008-Fix-profile-save-overwriting-password-with-empty-val.patch
   ];
 
