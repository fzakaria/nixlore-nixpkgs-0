From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traccar: evaluate use of minimal jdk
Date: Tue, 26 May 2026 05:29:21 +0000
Message-ID: <522507.c4540501907@nixpkgs.nixlore.dev>
In-Reply-To: <522507@nixpkgs.nixlore.dev>
References: <522507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522507#issuecomment-4540501907
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the answer is no, when using `jre_minimal`:
Logs
```
Mai 26 07:24:57 rpi5 traccar[45027]: Exception in thread "main" java.lang.NoClassDefFoundError: java/util/logging/Logger
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.jul.JDK14LoggerFactory.<init>(JDK14LoggerFactory.java:54)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.jul.JULServiceProvider.initialize(JULServiceProvider.java:52)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.bind(LoggerFactory.java:201)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.performInitialization(LoggerFactory.java:187)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.getProvider(LoggerFactory.java:511)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.getILoggerFactory(LoggerFactory.java:497)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.getLogger(LoggerFactory.java:446)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.slf4j.LoggerFactory.getLogger(LoggerFactory.java:472)
Mai 26 07:24:57 rpi5 traccar[45027]:         at org.traccar.Main.<clinit>(Main.java:42)
Mai 26 07:24:57 rpi5 traccar[45027]: Caused by: java.lang.ClassNotFoundException: java.util.logging.Logger
Mai 26 07:24:57 rpi5 traccar[45027]:         at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:641)
Mai 26 07:24:57 rpi5 traccar[45027]:         at java.base/jdk.internal.loader.ClassLoaders$AppClassLoader.loadClass(ClassLoaders.java:188)
Mai 26 07:24:57 rpi5 traccar[45027]:         at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:526)
Mai 26 07:24:57 rpi5 traccar[45027]:         ... 9 more
Mai 26 07:24:57 rpi5 systemd[1]: traccar.service: Main process exited, code=exited, status=1/FAILURE
Mai 26 07:24:57 rpi5 systemd[1]: traccar.service: Failed with result 'exit-code'.
```
