From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: fix build on Darwin
Date: Fri, 22 May 2026 20:25:34 +0000
Message-ID: <519643.c4522487128@nixpkgs.nixlore.dev>
In-Reply-To: <519643@nixpkgs.nixlore.dev>
References: <519643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519643#issuecomment-4522487128
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this easier to review (because the diff of the patch is hard to read), this PR replaces this patch:

```
-        include(clang_path_include)
+        include("libclang.so*")
```

with this one:

```
def clang_path_include = (Os.isFamily(Os.FAMILY_UNIX) && !Os.isFamily(Os.FAMILY_MAC)) ?
-            "libclang.so.${clang_version}" : "*clang*"
+            "libclang.so*" : "*clang*"
```

So the binding `clang_path_include` is _set_ to a modified value _only for Linux_ rather than replacing the binding with a _Linux-specific constant_ and thereby breaking Darwin.
