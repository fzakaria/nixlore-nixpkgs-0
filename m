From: "GnomedDev" <daisy2005thomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] espeak-ng: Fix mbrola functionality due to broken path
Date: Mon, 13 Jul 2026 14:13:19 +0000
Message-ID: <541467.patch.6eae54ab1231@nixpkgs.nixlore.dev>
In-Reply-To: <541467@nixpkgs.nixlore.dev>
References: <541467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541467/commits/6eae54ab1231a164842896b9382c09c57a1dd235
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espeak-ng/mbrola.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/es/espeak-ng/mbrola.patch b/pkgs/by-name/es/espeak-ng/mbrola.patch
index 47a1560ee569..ae3637e4868b 100644
--- a/pkgs/by-name/es/espeak-ng/mbrola.patch
+++ b/pkgs/by-name/es/espeak-ng/mbrola.patch
@@ -7,7 +7,7 @@ index e3e4b702..de06dd21 100644
  
  		snprintf(charbuf, sizeof(charbuf), "%g", mbr_volume);
 -		execlp("mbrola", "mbrola", "-e", "-v", charbuf,
-+		execlp("@mbrola/bin/mbrola@", "mbrola", "-e", "-v", charbuf,
++		execlp("@mbrola@/bin/mbrola", "mbrola", "-e", "-v", charbuf,
  		       voice_path, "-", "-.wav", (char *)NULL);
  		/* if execution reaches this point then the exec() failed */
  		snprintf(mbr_errorbuf, sizeof(mbr_errorbuf),
