From: "Nicothekiller" <nicolasnaran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: fix fontconfig path remap
Date: Sun, 07 Jun 2026 22:04:00 +0000
Message-ID: <529277.patch.744888f46acc@nixpkgs.nixlore.dev>
In-Reply-To: <529277@nixpkgs.nixlore.dev>
References: <529277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529277/commits/744888f46acc7824057fd2a06d80a94587e3fbf8
X-GitHub-Login: Nicothekiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous path (/run/current-system/sw/share/X11/fonts) is wrong
because flatpak never looks at that dir. Fixed by updating dir in remap
to /usr/share/fonts. Details in the issue #528859.
---
 pkgs/by-name/fl/flatpak/fix-fonts-icons.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/fix-fonts-icons.patch b/pkgs/by-name/fl/flatpak/fix-fonts-icons.patch
index c94d7a84f4c9..9e2524df83e5 100644
--- a/pkgs/by-name/fl/flatpak/fix-fonts-icons.patch
+++ b/pkgs/by-name/fl/flatpak/fix-fonts-icons.patch
@@ -66,7 +66,7 @@ index 94ad013..5c9f55e 100644
 +                              NULL);
 +      g_string_append_printf (xml_snippet,
 +                              "\t<remap-dir as-path=\"%s\">/run/host/fonts</remap-dir>\n",
-+                              "/run/current-system/sw/share/X11/fonts");
++                              "/usr/share/fonts");
 +    }
  
    if (g_file_test ("/usr/local/share/fonts", G_FILE_TEST_EXISTS))
