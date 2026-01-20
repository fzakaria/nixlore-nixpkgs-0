From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libredirect: add some missing calls
Date: Tue, 20 Jan 2026 22:08:29 +0000
Message-ID: <472352.c3775181825@nixpkgs.nixlore.dev>
In-Reply-To: <472352@nixpkgs.nixlore.dev>
References: <472352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472352#issuecomment-3775181825
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `offsetof` it looks like you need to `#include <stddef.h>`, and I'm not sure if macos _has_ `llistxattr`.

The "incompatible function pointer" error looks like a genuine issue, even on linux the man page describes the signatures as
```
ssize_t listxattr(const char *path, char *_Nullable list, size_t size);
ssize_t llistxattr(const char *path, char *_Nullable list, size_t size);
ssize_t flistxattr(int fd, char *_Nullable list, size_t size);
```
