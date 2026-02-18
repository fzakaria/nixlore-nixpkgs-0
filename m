From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] calibre: apply fix for CVE-2026-25731 and CVE-2026-25635
Date: Wed, 18 Feb 2026 02:26:57 +0000
Message-ID: <491575.c3918140643@nixpkgs.nixlore.dev>
In-Reply-To: <491575@nixpkgs.nixlore.dev>
References: <491575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491575#issuecomment-3918140643
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps, here's a bash command that shows the diff between the calibre patch and the one I added to nixpkgs, needs to be run in the working tree of the changes:
```bash
diff <(curl https://github.com/kovidgoyal/calibre/commit/f0649b27512e987b95fcab2e1e0a3bcdafc23379.patch) pkgs/by-name/ca/calibre/CVE-2026-25731.patch
```
The output of this on my machine was:
```diff
< @@ -56,6 +56,7 @@ dependencies = [
<       "xxhash == 3.6.0",
<      "tzdata == 2025.2",
<      "tzlocal == 5.3.1",
---
> @@ -54,6 +54,7 @@ dependencies = [
>       "PyQt6_WebEngine == 6.8.0",
>       "MacFSEvents == 0.8.4; sys_platform == 'darwin'",
>       "xxhash == 3.3.0",
54c54
< @@ -97,7 +98,6 @@ exclude = [
---
> @@ -94,7 +95,6 @@ exclude = [
62c62
< @@ -145,7 +145,7 @@ unfixable = ['PIE794', 'ISC001']
---
> @@ -142,7 +142,7 @@ unfixable = ['PIE794', 'ISC001']
71c71
< @@ -263,7 +263,6 @@ skip = [
---
> @@ -260,7 +260,6 @@ skip = [
79c79
< @@ -279,7 +278,6 @@ exclude = [
---
> @@ -276,7 +276,6 @@ exclude = [
```
