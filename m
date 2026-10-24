From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpkg: handle multiple sources in unpack setup-hook
Date: Sat, 24 Oct 2026 12:09:11 +0000
Message-ID: <578300.patch.0fb6ee07fb98@nixpkgs.nixlore.dev>
In-Reply-To: <578300@nixpkgs.nixlore.dev>
References: <578300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578300/commits/0fb6ee07fb989a985398ab95f7c6ccea8e49e894
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpkg/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dpkg/setup-hook.sh b/pkgs/by-name/dp/dpkg/setup-hook.sh
index 326f06eff318..057c98d1ee29 100644
--- a/pkgs/by-name/dp/dpkg/setup-hook.sh
+++ b/pkgs/by-name/dp/dpkg/setup-hook.sh
@@ -7,6 +7,6 @@ _tryDpkgDeb() {
     #
     # We instead only use dpkg-deb to extract the tarfile containing the files
     # we want from the .deb, then finish extracting with tar directly.
-    mkdir root
+    mkdir -p root
     dpkg-deb --fsys-tarfile "$curSrc" | tar --extract --directory=root
 }
