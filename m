From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gnat-bootstrap{,15}: 15.2.0-1 -> 15.3.0-1
Date: Sat, 13 Jun 2026 11:50:25 +0000
Message-ID: <531338.patch.a75ad61ad2a2@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338/commits/a75ad61ad2a2e91417099edf7a0efec85698b6a4
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gnat-bootstrap/default.nix      | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 650bf5b37e40..6a07f0502832 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -83,31 +83,28 @@ stdenv.mkDerivation (
         }
         .${stdenv.hostPlatform.system} or throwUnsupportedSystem;
         "15" = {
-          gccVersion = "15.2.0";
+          gccVersion = "15.3.0";
+          alireRevision = "1";
         }
         // {
           x86_64-darwin = {
-            alireRevision = "1";
             inherit url;
-            hash = "sha256-1YTqWsLBwNH/GBAtF5CL/YZHQvfE/3PE0LlLJ9HmjAg=";
-            upstreamTriplet = "x86_64-apple-darwin22.6.0";
+            hash = "sha256-VUEX89/ZXXxE0ks61unWoM0Oza6v4v3EwJs0vSDBwTQ=";
+            upstreamTriplet = "x86_64-apple-darwin24.6.0";
           };
           x86_64-linux = {
-            alireRevision = "1";
             inherit url;
-            hash = "sha256-b4hAg3ifoBRqgPxpfMYuOdunw7wzRTL/G5YGBO+im24=";
+            hash = "sha256-8CDxqAQW7zskadfdzMjJqzPN8GZ2qu/7NWvcQLDis1s=";
             upstreamTriplet = "x86_64-pc-linux-gnu";
           };
           aarch64-linux = {
-            alireRevision = "1";
             inherit url;
-            hash = "sha256-0V/VHqOSYQI6LmvpUIHy3zB6hI3dG0njOcDsrg8oZq8=";
+            hash = "sha256-cLLYWqdZuEZxV4ofd0GtO/+pQDMKs6TAOrAHw3DgI94=";
             upstreamTriplet = "aarch64-linux-gnu";
           };
           aarch64-darwin = {
-            alireRevision = "2-pre0";
-            url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-15.2.0-2-macos-pre0/gnat-${stdenv.hostPlatform.system}-${finalAttrs.version}.tar.gz";
-            hash = "sha256-4bFtsjixfXYc8wYOc+5iAbp1MmiIS1h1NcdKno2IdJg=";
+            inherit url;
+            hash = "sha256-WKwNQJEghnXQLexKHswn494b4sz+usvgYEIoNaedzCk=";
             upstreamTriplet = "aarch64-apple-darwin24.6.0";
           };
         }
