From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: Also define `DLLTOOL<suffix>`
Date: Wed, 25 Nov 2026 16:45:41 +0000
Message-ID: <593159.patch.6ceaad78672e@nixpkgs.nixlore.dev>
In-Reply-To: <593159@nixpkgs.nixlore.dev>
References: <593159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593159/commits/6ceaad78672e99899de7062f866472325a6f2749
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've slowly been adding Windows/MinGW tools before, see

- c23028bdadd3864e15bf25caa1785208db4ae773 did for `windres` and
- f47cd80b293c90e22e7ef2f7a55742e74997b95b for `rc` / `RC<suffix>`.

Here is another such case.

For extra context, I noticed it because Meson was saying

    WARNING: ['lib', 'llvm-lib', 'dlltool'] do not work or were not found. Relinking will always happen on source changes.

Now it will find it, and I won't get as much relinking when
cross-compiling in my dev shell. Yay!
---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 1d67e65baf20..a3d752d5d182 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -55,7 +55,7 @@ fi
 export NIX_BINTOOLS${role_post}=@out@
 
 for cmd in \
-    ar as ld nm objcopy objdump readelf ranlib strip strings size windres rc
+    ar as ld nm objcopy objdump readelf ranlib strip strings size windres rc dlltool
 do
     if
         PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
