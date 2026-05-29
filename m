From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.redis: 7.4.0 -> 8.0.0
Date: Fri, 29 May 2026 07:11:19 +0000
Message-ID: <525406.r4387427909@nixpkgs.nixlore.dev>
In-Reply-To: <525406@nixpkgs.nixlore.dev>
References: <525406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525406#pullrequestreview-4387427909
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall LGTM. Built and tested a few dependencies.

> This currently breaks fakeredis.

Maybe something like this is a good patch to fix fakeredis? Part of it has already been added with https://github.com/cunla/fakeredis-py/commit/16e3fcae6b47de649b4b2953ad338ec0e831cd24.

patch
```patch
diff --git a/fakeredis/commands_mixins/connection_mixin.py b/fakeredis/commands_mixins/connection_mixin.py
index 973dfa8..6fafa52 100644
--- a/fakeredis/commands_mixins/connection_mixin.py
+++ b/fakeredis/commands_mixins/connection_mixin.py
@@ -96,7 +96,7 @@ class ConnectionCommandsMixin:
             elif args[i] == b"AUTH" and i + 2 < len(args):
                 user = args[i + 1]
                 password = args[i + 2]
-                self._server._acl.get_user_acl(user).check_password(password)
+                self._server.acl.get_user_acl(user).check_password(password)
                 i += 3
             else:
                 raise SimpleError(msgs.SYNTAX_ERROR_MSG)
diff --git a/test/test_internals/test_init_args.py b/test/test_internals/test_init_args.py
index f1befc9..02ef99e 100644
--- a/test/test_internals/test_init_args.py
+++ b/test/test_internals/test_init_args.py
@@ -148,7 +148,7 @@ class TestInitArgs:
         )
         fake_conn = db.connection_pool.make_connection()
         assert fake_conn.socket_connect_timeout == fake_conn.socket_timeout
-        assert fake_conn.socket_keepalive_options == {}
+        assert fake_conn.socket_keepalive_options ==  {4: 30, 5: 5, 6: 3}
 
     def test_repr(self):
         # repr is human-readable, so we only test that it doesn't crash,
```
