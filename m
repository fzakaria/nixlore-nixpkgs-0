From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: set protobuf_generate_PROTOC_EXE in setup-hook
Date: Wed, 21 Oct 2026 23:47:49 +0000
Message-ID: <577114.patch.ff2f30dd4358@nixpkgs.nixlore.dev>
In-Reply-To: <577114@nixpkgs.nixlore.dev>
References: <577114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577114/commits/ff2f30dd435826918b9bed4cb23b351ca0901094
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another CMake helper variable; this one tells protobuf_generate
which protoc to use (instead of protobuf::protoc, which will be wrong
for a cross-compiled build). It's available since v4.0.0, via:
https://github.com/Kitware/CMake/commit/53717488eaa75e931fc4226e1c5d139d1f59c0e8

This is essentially the same as the existing protoc-related helper
variables we're providing via the setup hook, so we can set it in the
same place.
---
 pkgs/development/libraries/protobuf/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/protobuf/setup-hook.sh b/pkgs/development/libraries/protobuf/setup-hook.sh
index a41f112ab2aa..c33061f08ff1 100644
--- a/pkgs/development/libraries/protobuf/setup-hook.sh
+++ b/pkgs/development/libraries/protobuf/setup-hook.sh
@@ -3,6 +3,7 @@ ProtobufCMakeFlags() {
     -DPROTOC_EXE="@build_protobuf@/bin/protoc"
     -DProtobuf_PROTOC_EXE="@build_protobuf@/bin/protoc"
     -DProtobuf_PROTOC_EXECUTABLE="@build_protobuf@/bin/protoc"
+    -Dprotobuf_generate_PROTOC_EXE="@build_protobuf@/bin/protoc"
   )
 }
 
