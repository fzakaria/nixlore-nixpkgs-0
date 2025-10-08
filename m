From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] server-box: fix build error: identifier 'xxx' preceded by whitespace in a literal operator declaration is deprecated
Date: Wed, 08 Oct 2025 04:46:13 +0000
Message-ID: <449770.patch.3bf045bb2c06@nixpkgs.nixlore.dev>
In-Reply-To: <449770@nixpkgs.nixlore.dev>
References: <449770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449770/commits/3bf045bb2c066b8b3c3c447c6b8faf849001ecf9
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/server-box/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/server-box/package.nix b/pkgs/by-name/se/server-box/package.nix
index 0c5d5481f8c2..5d5a5b4e19e0 100644
--- a/pkgs/by-name/se/server-box/package.nix
+++ b/pkgs/by-name/se/server-box/package.nix
@@ -34,6 +34,9 @@ flutter335.buildFlutterApplication {
     autoPatchelfHook
   ];
 
+  # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
+  CXXFLAGS = [ "-Wno-deprecated-literal-operator" ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "server-box";
