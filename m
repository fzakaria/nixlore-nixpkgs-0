From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Fri, 06 Mar 2026 14:14:12 +0000
Message-ID: <497181.c4011992352@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4011992352
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried enabling `doCheck`, but that lead to a slightly different build, which in turn failed its `versionCheckPhase`

to debug this, I added preCheck and postCheck phases and I found out that the `pkl-lsp-0.6.0.jar` file is `15.243.589` bytes after the buildPhase, and only `3.981.486` after the checkPhase

running the new binary produced by the checkPhase
```shell
/nix/store/8w685gy6y06rax7h1dqhbg8jic9yawfy-pkl-lsp-0.6.0/bin/pkl-lsp --version
```
results in this output
```text
Exception in thread "main" java.lang.NoClassDefFoundError: kotlin/jvm/internal/Intrinsics
	at org.pkl.lsp.cli.Main.main(Main.kt)
Caused by: java.lang.ClassNotFoundException: kotlin.jvm.internal.Intrinsics
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:580)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:490)
	... 1 more
```
