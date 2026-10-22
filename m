From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 22 Oct 2026 11:31:05 +0000
Message-ID: <571896.c6339676962@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6339676962
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up: CEF 156.0.7 became stable earlier today (2026-10-22 03:05 UTC), so the "highest stable" logic would now pick 156 instead of 154.0.34.

In case it saves you a step, the hashes for 156.0.7:
```
aarch64-linux = "sha256-z5gomsnBU79gkceYpsGjpWOWbMh+o6zzG1rBhJm+EUg=";
x86_64-linux = "sha256-RsVf/5XajVy+LbD7oWQT4+JovyQKXeGluDIuPKzca/0=";
```
156 also ships without `libEGL.so`/`libGLESv2.so`, so your guard is needed there too. I'm running `nixpkgs-review` with this PR + 156.0.7 locally and will post the results.
