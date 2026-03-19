From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog(6_1, 6_0): mark vulnerable
Date: Thu, 19 Mar 2026 16:08:06 +0000
Message-ID: <501348.patch.a06bcfbe8708@nixpkgs.nixlore.dev>
In-Reply-To: <501348@nixpkgs.nixlore.dev>
References: <501348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501348/commits/a06bcfbe8708e93212ec081493cded5bff240ade
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/graylog.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 3890f493f295..067fc030ea6d 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     inherit license;
     inherit maintainers;
+    knownVulnerabilities = lib.optionals (lib.versions.majorMinor version <= "6.1") [
+      "This package has been marked for EOL, please consider upgrading, see this for more information: https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm"
+    ];
     mainProgram = "graylogctl";
     platforms = platforms.unix;
   };
