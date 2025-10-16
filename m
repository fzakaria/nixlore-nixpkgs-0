From: "akar1ngo" <225354111+akar1ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litestream: add iana-etc to nativeBuildInputs
Date: Thu, 16 Oct 2025 22:21:50 +0000
Message-ID: <452750.patch.2fbf2f3f0fe7@nixpkgs.nixlore.dev>
In-Reply-To: <452750@nixpkgs.nixlore.dev>
References: <452750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452750/commits/2fbf2f3f0fe75c94614b0ed3cba40ecfee8e9e4b
X-GitHub-Login: akar1ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The transitive dependency modernc.org/libc attempts reading
/etc/protocols in a unit test. If the read fails, then the test fails.
---
 pkgs/by-name/li/litestream/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index 599aad76ba31..231ade9c6949 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -1,6 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  iana-etc,
   lib,
   nixosTests,
 }:
@@ -25,6 +26,10 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests) litestream; };
 
+  # The transitive dependency modernc.org/libc attempts reading /etc/protocols
+  # in a unit test. If the read fails, then the test fails.
+  nativeBuildInputs = [ iana-etc ];
+
   meta = with lib; {
     description = "Streaming replication for SQLite";
     mainProgram = "litestream";
