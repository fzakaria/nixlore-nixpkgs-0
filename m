From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=EF=BB=BFmusic-assistant:_2.9.4_->_2.9.6;_go-li?= =?utf-8?q?brespot:_init_at_0.7.4?=
Date: Sun, 05 Jul 2026 14:42:42 +0000
Message-ID: <537811.rc3525080299@nixpkgs.nixlore.dev>
In-Reply-To: <537811.patch.75d96b8f258f@nixpkgs.nixlore.dev>
References: <537811@nixpkgs.nixlore.dev> <537811.patch.75d96b8f258f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537811#discussion_r3525080299
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix

The new Spotify Connect provider fails with

```
ERROR (MainThread) [music_assistant.controllers.config] Failed to load provider module for spotify_connect: multiple exception types must be parenthesized (client.py, line 58)
```

because https://github.com/music-assistant/server/blob/2.9.5/music_assistant/providers/spotify_connect/client.py#L58 is Python 3.14+ syntax.

Unsure if we want patch this or wait for Python 3.14.

```diff
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f5b97d0507f9..fa852494a13b 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -85,6 +85,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
+
+    # SyntaxError: multiple exception types must be parenthesized
+    ./python-3.13-compat.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/mu/music-assistant/python-3.13-compat.patch b/pkgs/by-name/mu/music-assistant/python-3.13-compat.patch
new file mode 100644
index 000000000000..da8981dfde0c
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/python-3.13-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/music_assistant/providers/spotify_connect/client.py b/music_assistant/providers/spotify_connect/client.py
+index cd610cf4d..6b3294233 100644
+--- a/music_assistant/providers/spotify_connect/client.py
++++ b/music_assistant/providers/spotify_connect/client.py
+@@ -55,7 +55,7 @@ class GoLibrespotClient:
+                 ) as resp:
+                     if resp.status == HTTPStatus.OK:
+                         return True
+-            except ClientError, TimeoutError, OSError:
++            except (ClientError, TimeoutError, OSError):
+                 pass
+             await asyncio.sleep(0.25)
+         return False

```
