From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.mailutils: fix build
Date: Sat, 23 Aug 2025 14:21:26 +0000
Message-ID: <436206.patch.0a55526134f3@nixpkgs.nixlore.dev>
In-Reply-To: <436206@nixpkgs.nixlore.dev>
References: <436206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436206/commits/0a55526134f3d121cc28a865384cc94f2446ff10
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../don-t-use-descrypt-password-in-the-test-suite.patch         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
index ac85496018ad..7f224c73954b 100644
--- a/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
+++ b/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
@@ -31,7 +31,7 @@ index 930861d8a..3b67844d2 100644
  }
  
  set POP3D_ETC_DIR "$MU_DATA_DIR/etc"
-+set MU_PASSWD_HASH [exec mkpasswd --method=yescrypt guessme]
++set MU_PASSWD_HASH [exec mkpasswd -m yescrypt guessme]
  mu_makespool "$MU_RC_DIR" "$POP3D_ETC_DIR"
  mu_create_config pop3d
  
