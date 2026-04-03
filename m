From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: warn on usage of mingw aliases
Date: Fri, 03 Apr 2026 21:01:16 +0000
Message-ID: <506402.patch.eafa8f6878a6@nixpkgs.nixlore.dev>
In-Reply-To: <506402@nixpkgs.nixlore.dev>
References: <506402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506402/commits/eafa8f6878a6c183c27674577f72c108efaeee21
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 88207cb845c1..a5975dbcc044 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -368,11 +368,11 @@ rec {
   };
 
   # mingw-64 back compat
-  # TODO: Warn after 26.05, and remove after 26.11.
-  mingw32 = mingw-msvcrt-i686;
-  mingwW64 = mingw-msvcrt-x86_64;
-  ucrt64 = mingw-ucrt-x86_64;
-  ucrtAarch64 = mingw-ucrt-aarch64;
+  # TODO: remove in 27.05
+  mingw32 = lib.warnOnInstantiate "mingw32 has been replaced by mingw-msvcrt-i686" mingw-msvcrt-i686;
+  mingwW64 = lib.warnOnInstantiate "mingwW64 has been replaced by mingw-msvcrt-x86_64" mingw-msvcrt-x86_64;
+  ucrt64 = lib.warnOnInstantiate "ucrt64 has been replaced by mingw-ucrt-x86_64" mingw-ucrt-x86_64;
+  ucrtAarch64 = lib.warnOnInstantiate "ucrtAarch64 has been replaced by mingw-ucrt-aarch64" mingw-ucrt-aarch64;
 
   # Target the MSVC ABI
   x86_64-windows = {
