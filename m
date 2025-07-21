From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Mon, 21 Jul 2025 10:06:35 +0000
Message-ID: <426285.c3096015956@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3096015956
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the [workaround](https://youtrack.jetbrains.com/issue/JBR-5948/Intellij-crash-at-C-libstdc.so.60xd2194-stdcodecvtutf8utf16basechar16tdounshift#focus=Comments-27-11446996.0-0) help? I couldn't yet reproduce this. I would declare this a Jetbrains issue to be open, though chances are this could be solved by updating the used JCEF (and maybe building the CEF binaries from source, they are currently downloaded pre-built and then patched)

I can't test workaround or help with this PR any further due to being away from my main PC, however here are several important details:

Before attempting to reproduce this issue on any project, make sure you remove the jcef cache (for example `~/.cache/JetBrains/PyCharm2025.1/jcef_cache`).

I didn't remove the cache while checking [this PR](https://github.com/NixOS/nixpkgs/pull/425529), so it probably segfaults too. And [another one](https://github.com/NixOS/nixpkgs/pull/419026) is confirmed to segfault.

This is very unlikely to be a JetBrains issue. It happens with both old and new jbr-jcef when:
```
separateDebugInfo = true;
__structuredAttrs = true;
```
I guess having both set to true has the side effect of changing some sneaky environment variable (no idea which one) during building process and that causes segfault later.

For now I've overridden both to false:
```
separateDebugInfo = false;
__structuredAttrs = false;
```
And everything works as expected.
