From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift: fix build with gcc15
Date: Mon, 29 Sep 2025 09:53:16 +0000
Message-ID: <447127.patch.bfaa0ba8747d@nixpkgs.nixlore.dev>
In-Reply-To: <447127@nixpkgs.nixlore.dev>
References: <447127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447127/commits/bfaa0ba8747da74986af893cf082585e017d9e60
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR:
https://www.github.com/apache/thrift/pull/3078
https://github.com/apache/thrift/commit/947ad66940cfbadd9b24ba31d892dfc1142dd330

Fixes build failure with gcc15:
```
In file included from /build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.cpp:20:
/build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.h:47:26:
error: 'int64_t' has not been declared
   47 |   virtual bool timedlock(int64_t milliseconds) const;
      |                          ^~~~~~~
/build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.h:25:1:
note: 'int64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   24 | #include <thrift/TNonCopyable.h>
  +++ |+#include <cstdint>
   25 |
/build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.h:60:29:
error: 'int64_t' has not been declared
   60 |   Guard(const Mutex& value, int64_t timeout = 0) : mutex_(&value) {
      |                             ^~~~~~~
/build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.h:60:29:
note: 'int64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
In file included from /build/thrift-0.18.1/lib/cpp/src/thrift/transport/TServerSocket.h:25,
                 from /build/thrift-0.18.1/lib/cpp/src/thrift/transport/TSSLServerSocket.h:23,
                 from /build/thrift-0.18.1/lib/cpp/src/thrift/transport/TSSLServerSocket.cpp:21:
/build/thrift-0.18.1/lib/cpp/src/thrift/concurrency/Mutex.h:47:26: error: 'int64_t' has not been declared
   47 |   virtual bool timedlock(int64_t milliseconds) const;
      |                          ^~~~~~~
```
---
 pkgs/by-name/th/thrift/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 7b32a64faad9..5fa00121823e 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -96,6 +96,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/apache/thrift/commit/eae3ac418f36c73833746bcd53e69ed8a12f0e1a.diff";
       hash = "sha256-0jlN4fo94cfGFUKcLFQgVMI/x7uxn5OiLiFk6txVPzs=";
     })
+    # Fix build with gcc15
+    # https://github.com/apache/thrift/pull/3078
+    (fetchpatch {
+      name = "thrift-add-missing-cstdint-include-gcc15.patch";
+      url = "https://github.com/apache/thrift/commit/947ad66940cfbadd9b24ba31d892dfc1142dd330.patch";
+      hash = "sha256-pWcG6/BepUwc/K6cBs+6d74AWIhZ2/wXvCunb/KyB0s=";
+    })
   ];
 
   cmakeFlags = [
