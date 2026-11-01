From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Sun, 01 Nov 2026 14:53:16 +0000
Message-ID: <578819.c6559568045@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6559568045
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you run the following command and share its output?

```bash
LD_DEBUG=libs wine /path/to/thprac.exe > wine-ld-debug.log 2>&1
```

I'm trying to verify which EGL implementation Wine actually loads. The Wine error occurs while querying EGL client extensions, before an EGL display is initialized, so the exact `libEGL.so.1` path is important.

It would also be useful to compare the output with Mesa 26.2.3 (working) and 26.2.4 (failing), if possible.
