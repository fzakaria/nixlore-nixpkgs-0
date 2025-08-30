From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenet: repair WebOfTrust plugin
Date: Sat, 30 Aug 2025 10:48:59 +0000
Message-ID: <438580.patch.3a3ed0b476b0@nixpkgs.nixlore.dev>
In-Reply-To: <438580@nixpkgs.nixlore.dev>
References: <438580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438580/commits/3a3ed0b476b02c9cb950c1df281be47839475c1d
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, we received:

```
The plugin WebOfTrust could not be loaded: class java.lang.reflect.InaccessibleObjectException: Unable to make field private final java.lang.String java.lang.Enum.name accessible: module java.base does not "opens java.lang" to unnamed module @365185bd
       at java.base/java.lang.reflect.AccessibleObject.throwInaccessibleObjectException(AccessibleObject.java:391)
       at java.base/java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:367)
       at java.base/java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:315)
       at java.base/java.lang.reflect.Field.checkCanSetAccessible(Field.java:183)
       at java.base/java.lang.reflect.Field.setAccessible(Field.java:177)
       at com.db4o.internal.JDK_1_2.setAccessible(JDK_1_2.java:150)
       at com.db4o.internal.Platform4.setAccessible(Platform4.java:615)
```

More info: https://stackoverflow.com/a/74714838
---
 pkgs/by-name/fr/freenet/freenetWrapper | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freenet/freenetWrapper b/pkgs/by-name/fr/freenet/freenetWrapper
index 5e4e43d08a1b..d0e130599076 100755
--- a/pkgs/by-name/fr/freenet/freenetWrapper
+++ b/pkgs/by-name/fr/freenet/freenetWrapper
@@ -14,4 +14,9 @@ cp -u -- @seednodes@/seednodes.fref $FREENET_HOME/seednodes.fref
 chmod u+rw -- $FREENET_HOME/seednodes.fref
 
 cd -- $FREENET_HOME
-exec @jre@/bin/java -Xmx1024M freenet.node.NodeStarter "$@"
+# The `--add-opens` lines are needed to get the WebOfTrust plugin to work.
+exec @jre@/bin/java -Xmx1024M \
+  --add-opens java.base/java.lang=ALL-UNNAMED \
+  --add-opens java.base/java.nio=ALL-UNNAMED \
+  --add-opens java.base/sun.nio.ch=ALL-UNNAMED \
+  freenet.node.NodeStarter "$@"
