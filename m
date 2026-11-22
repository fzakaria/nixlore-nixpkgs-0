From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: run tests by default on linux
Date: Sun, 22 Nov 2026 00:22:36 +0000
Message-ID: <584564.c7071507463@nixpkgs.nixlore.dev>
In-Reply-To: <584564@nixpkgs.nixlore.dev>
References: <584564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584564#issuecomment-7071507463
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
not ok /logger/long-invalid-body-length - GLib-FATAL-ERROR: ../glib/gmem.c:106: failed to allocate 2147483648 bytes
```

https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.8.1/tests/logger-test.c?ref_type=tags#L522

Upstream is aware of the issue: https://gitlab.gnome.org/GNOME/libsoup/-/work_items/556

Opened a PR to disable the failing test: https://github.com/NixOS/nixpkgs/pull/591529. I guess if 32-bit test failures in libsoup continue to annoy us, we can still disable them outright later.
