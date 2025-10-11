From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.parse: Default glibc ppc64 to ELFv1 ABI
Date: Sat, 11 Oct 2025 19:06:38 +0000
Message-ID: <451088.patch.37492033ebac@nixpkgs.nixlore.dev>
In-Reply-To: <451088@nixpkgs.nixlore.dev>
References: <451088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451088/commits/37492033ebaca346bc3d16ac02b18170378105a6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index bbb0fa9d5582..c76aa592fc28 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -919,9 +919,9 @@ rec {
           else if isLinux parsed || isWindows parsed then
             if isAarch32 parsed then
               if versionAtLeast (parsed.cpu.version or "0") "6" then abis.gnueabihf else abis.gnueabi
-            # Default ppc64 BE to ELFv2
+            # Default ppc64 BE to ELFv1
             else if isPower64 parsed && isBigEndian parsed then
-              abis.gnuabielfv2
+              abis.gnuabielfv1
             else
               abis.gnu
           else
