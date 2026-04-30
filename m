From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: don't leak bundled nss via `LD_LIBRARY_PATH`
Date: Thu, 30 Apr 2026 20:22:01 +0000
Message-ID: <515164.patch.bc657814a10f@nixpkgs.nixlore.dev>
In-Reply-To: <515164@nixpkgs.nixlore.dev>
References: <515164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515164/commits/bc657814a10f12fad8fcafec8a2a1ef8f6d08d8d
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord pins an older nss (currently 3.112.3) that is exported via
`LD_LIBRARY_PATH` and leaks to xdg-open's children

Discord's own ELF has libnss3.so in DT_NEEDED, so autoPatchelfHook
resolves it via rpath; LD_LIBRARY_PATH is not needed.

Fixes #514859
---
 .../networking/instant-messengers/discord/linux.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 8304d23ce9ce..22a815d4f3f7 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -151,7 +151,9 @@ let
       libxrender
       libxtst
       nspr
-      nss
+      # nss is intentionally NOT in libPath: it would leak via LD_LIBRARY_PATH
+      # to xdg-open and break Firefox children when versions diverge (#514859,
+      # PR #186603)
       libxcb
       libxkbcommon
       pango
