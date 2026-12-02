From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch on x86_64-linux
Date: Wed, 02 Dec 2026 16:19:43 +0000
Message-ID: <596674.c7351779661@nixpkgs.nixlore.dev>
In-Reply-To: <596674@nixpkgs.nixlore.dev>
References: <596674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596674#issuecomment-7351779661
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happened because this commit (https://github.com/NixOS/nixpkgs/commit/3650b5b0e86734bd72216a1c610798ddef06ab53) removed eval but left escaped quotes around `$APPLICATION_LD_LIBRARY_PATH`. Those quotes now become literal characters in `LD_LIBRARY_PATH` breaking runtime dependencies. @SFrijters 

```diff
-        wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : \"$APPLICATION_LD_LIBRARY_PATH\")
+        wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : "$APPLICATION_LD_LIBRARY_PATH")
```

https://github.com/NixOS/nixpkgs/pull/562933
