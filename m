From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 02 Apr 2026 23:28:21 +0000
Message-ID: <485812.c4180991084@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4180991084
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 26.1 should use JBR 25 at runtime

Where are you getting this from? Right now we use the same to build & run and the binaries provided by JetBrains are also using 21 during runtime:

> PyCharm 2026.1
>
> Build #PY-261.22158.340, built on March 30, 2026
>
> <...>
>
> Runtime version: 21.0.9+7-nixos amd64 (JCEF 137.0.17)
> VM: OpenJDK 64-Bit Server VM by JetBrains s.r.o.

If this is the case this can please not be merged without also providing a copy with JBR 21 like we did when we had 17 still in the tree for the same reason.

EDIT: Well I mean I guess we are actually injecting the JBR ourselves, I kinda missed that. But the `jbr/release` file inside the raw tarballs also state `JAVA_VERSION="21.0.10"`
