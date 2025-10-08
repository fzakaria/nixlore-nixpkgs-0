From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix parse when the platform version contains a minor component
Date: Wed, 08 Oct 2025 21:11:56 +0000
Message-ID: <450068.patch.f4e08271a62d@nixpkgs.nixlore.dev>
In-Reply-To: <450068@nixpkgs.nixlore.dev>
References: <450068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450068/commits/f4e08271a62d0b99ccc6316af72517564d59aa28
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/compose-android-packages.nix            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index a58e84ceb76f..6222b629f8df 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -110,7 +110,9 @@ in
             1
           else
             coerceInt (parseVersion repo "platforms" minPlatformVersion);
-        latestPlatformVersionInt = lib.max minPlatformVersionInt (coerceInt repo.latest.platforms);
+        latestPlatformVersionInt = lib.max minPlatformVersionInt (
+          coerceInt (lib.versions.major repo.latest.platforms)
+        );
         firstPlatformVersionInt = lib.max minPlatformVersionInt (
           latestPlatformVersionInt - (lib.max 1 numLatestPlatformVersions) + 1
         );
