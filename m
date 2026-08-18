From: "dmezhnov" <dmezhnov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dart-application: pass pubspec.lock as a store path
Date: Tue, 18 Aug 2026 03:44:06 +0000
Message-ID: <553638.c5323323069@nixpkgs.nixlore.dev>
In-Reply-To: <553638@nixpkgs.nixlore.dev>
References: <553638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553638#issuecomment-5323323069
X-GitHub-Login: dmezhnov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of #553331, which predates this by a day and fixes the same bug in a better shape: `env.pubspecLockFilePath` merged with the caller's `env` (so it stays overridable), plus the `commet-chat` migration.

In case any of it is useful over there, this is what I checked locally before opening this PR:

* with the builder fixed, a package that sets `__structuredAttrs = true` (`knitcalc`, `flutter341.buildFlutterApplication`) builds and runs with no per-package workaround at all;
* no regression for packages that do not set the flag: `dart-sass` 1.102.0 and `protoc-gen-dart` 25.0.0 rebuilt through an overlay swapping in the patched `buildDartApplication`, both build, `sass --version` → 1.102.0.

Thanks @qzylinra for the pointer.

Disclosure: this comment, and the changes in this PR, were written with Claude Code (claude-opus-5).
