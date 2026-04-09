From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] birdfont: fix build failure; birdfont,xmlbird: adopt, modernize, move to by-name
Date: Thu, 09 Apr 2026 22:14:00 +0000
Message-ID: <508450.c4217972601@nixpkgs.nixlore.dev>
In-Reply-To: <508450@nixpkgs.nixlore.dev>
References: <508450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508450#issuecomment-4217972601
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508450`
Commit: [`6c07744fcb1e38bff4d73a499d59fca4c61aa356`](https://github.com/NixOS/nixpkgs/commit/6c07744fcb1e38bff4d73a499d59fca4c61aa356) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c07744fcb1e38bff4d73a499d59fca4c61aa356..pull/508450/head))
Merge: [`155d9c096ad773f5f6c608eea256b28afaa69a4e`](https://github.com/NixOS/nixpkgs/commit/155d9c096ad773f5f6c608eea256b28afaa69a4e)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/24215301051

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- birdfont
- openscap
- scap-security-guide
- xmlbird

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- birdfont
- openscap
- scap-security-guide
- xmlbird

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xmlbird

---

Error logs: `x86_64-darwin`

xmlbird
<pre>
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
mkdir -p build/bin
mkdir -p build/libxmlbird
[ -e &quot;build/libxmlbird/placeholder&quot; ] || touch &quot;build/libxmlbird/placeholder&quot;
valac        -C         --pkg posix         --vapidir=./         --basedir build/libxmlbird/                           --enable-experimental         --library libxmlbird         --vapi=./build/xmlbird.vapi         -H build/xmlbird/xmlbird.h         libxmlbird/*.vala
libxmlbird/XmlString.vala:162.10-162.15: warning: `string.ndup&#x27; is deprecated. Use string.substring
  162 | 		return s.ndup (length);
      | 		       ^~~~~~
libxmlbird/Tag.vala:471.7-471.9: warning: Local variable `end&#x27; declared but never used
  471 | 		int end = index;
      | 		    ^~~
libxmlbird/Tag.vala:476.7-476.19: warning: Local variable `closing_slash&#x27; declared but never used
  476 | 		int closing_slash = start;
      | 		    ^~~~~~~~~~~~~
Compilation succeeded - 3 warning(s)
gcc              -c build/libxmlbird/Attribute.c             -I ./build/xmlbird             -fPIC             $(pkg-config --cflags glib-2.0)             -o build/libxmlbird/Attribute.o
sh: line 1: gcc: command not found
Error: sh -c &quot;gcc              -c build/libxmlbird/Attribute.c             -I ./build/xmlbird             -fPIC             $(pkg-config --cflags glib-2.0)             -o build/libxmlbird/Attribute.o&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xmlbird

---

Error logs: `aarch64-darwin`

xmlbird
<pre>
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
mkdir -p build/bin
mkdir -p build/libxmlbird
[ -e &quot;build/libxmlbird/placeholder&quot; ] || touch &quot;build/libxmlbird/placeholder&quot;
valac        -C         --pkg posix         --vapidir=./         --basedir build/libxmlbird/                           --enable-experimental         --library libxmlbird         --vapi=./build/xmlbird.vapi         -H build/xmlbird/xmlbird.h         libxmlbird/*.vala
libxmlbird/XmlString.vala:162.10-162.15: warning: `string.ndup&#x27; is deprecated. Use string.substring
  162 | 		return s.ndup (length);
      | 		       ^~~~~~
libxmlbird/Tag.vala:471.7-471.9: warning: Local variable `end&#x27; declared but never used
  471 | 		int end = index;
      | 		    ^~~
libxmlbird/Tag.vala:476.7-476.19: warning: Local variable `closing_slash&#x27; declared but never used
  476 | 		int closing_slash = start;
      | 		    ^~~~~~~~~~~~~
Compilation succeeded - 3 warning(s)
gcc              -c build/libxmlbird/Attribute.c             -I ./build/xmlbird             -fPIC             $(pkg-config --cflags glib-2.0)             -o build/libxmlbird/Attribute.o
sh: line 1: gcc: command not found
Error: sh -c &quot;gcc              -c build/libxmlbird/Attribute.c             -I ./build/xmlbird             -fPIC             $(pkg-config --cflags glib-2.0)             -o build/libxmlbird/Attribute.o&quot;</pre>
