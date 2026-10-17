From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fonttools: init top-level package using `toPythonApplication`
Date: Sat, 17 Oct 2026 13:42:52 +0000
Message-ID: <575266.patch.4e16a4b3cdee@nixpkgs.nixlore.dev>
In-Reply-To: <575266@nixpkgs.nixlore.dev>
References: <575266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575266/commits/4e16a4b3cdeec2d0d80196133c5ff71b454086aa
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fonttools is also used as an application, not only as a library.

https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function
---
 pkgs/by-name/fo/fonttools/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/fo/fonttools/package.nix

diff --git a/pkgs/by-name/fo/fonttools/package.nix b/pkgs/by-name/fo/fonttools/package.nix
new file mode 100644
index 000000000000..ba0a9d92e212
--- /dev/null
+++ b/pkgs/by-name/fo/fonttools/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.fonttools
