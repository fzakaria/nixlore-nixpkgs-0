From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vinyl-cache (on -darwin)
Date: Fri, 20 Mar 2026 11:59:16 +0000
Message-ID: <495368.c4097528271@nixpkgs.nixlore.dev>
In-Reply-To: <495368@nixpkgs.nixlore.dev>
References: <495368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495368#issuecomment-4097528271
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260320115916.HOYPZ95hjOimeZRTLTAnyfB1pexG3O2KH2tXfQ0HRKg@z>

One part of this build failure is that usage of syscalls not available on darwin have been unconditionally enabled.

```diff
diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 6d50f051655a..55ac4f1c3570 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -58,11 +58,14 @@ let
       ++ lib.optional stdenv.hostPlatform.isLinux jemalloc;

       configureFlags = [
-        # the checks behind those to not work when doing cross but for simplicity we always define them
+        # the checks behind those do not work when cross-compiling, so we pre-define them here
         "ac_cv_have_tcp_fastopen=yes"
+        "PYTHON=${buildPackages.python3.interpreter}"
+      ]
+      # TCP_KEEPIDLE and close_range are not available on Darwin
+      ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
         "ac_cv_have_tcp_keep=yes"
         "ac_cv_have_working_close_range=yes"
-        "PYTHON=${buildPackages.python3.interpreter}"
       ];

       buildFlags = [ "localstatedir=/var/run" ];
```

But even with these fixes, we still get linker errors :\
