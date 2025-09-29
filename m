From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: disable update check
Date: Mon, 29 Sep 2025 21:19:21 +0000
Message-ID: <447305.patch.31d7fc92f8dd@nixpkgs.nixlore.dev>
In-Reply-To: <447305@nixpkgs.nixlore.dev>
References: <447305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447305/commits/31d7fc92f8ddbb1efebe6d2e787f01b0bd8e3f70
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrive/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 312f23b3eebe..6247bc7397c9 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -60,6 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeatureAs withSystemd "systemduserunitdir" "${placeholder "out"}/lib/systemd/user")
   ];
 
+  postPatch = ''
+    substituteInPlace src/main.d \
+    --replace-fail "addLogEntry(\"Checking Application Version ...\", [\"verbose\"]);" "addLogEntry(\"Update check has been disabled by Nixpkgs maintainers. \nCreate an issue on Nixpkgs if this package is out of date.\", [\"verbose\"]);" \
+    --replace-fail "checkApplicationVersion();" " "
+  '';
+
   # we could also pass --enable-completions to configure but we would then have to
   # figure out the paths manually and pass those along.
   postInstall = ''
