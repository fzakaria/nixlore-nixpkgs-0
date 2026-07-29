From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Wed, 29 Jul 2026 02:32:54 +0000
Message-ID: <544083.c5112133044@nixpkgs.nixlore.dev>
In-Reply-To: <544083@nixpkgs.nixlore.dev>
References: <544083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544083#issuecomment-5112133044
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected, and the issue appeared at #541843 which contains #541370 and more precisely 2bd3200bbc2209e200883ef21f531e6c9f7fb126, which seems very likely to be the reason for this build failure.
I did (AI did) a quick and dirty patch which fix the build.
```diff
diff --git a/src/poetry/utils/env/base_env.py b/src/poetry/utils/env/base_env.py
index b0c42d3..f486d34 100644
--- a/src/poetry/utils/env/base_env.py
+++ b/src/poetry/utils/env/base_env.py
@@ -165,6 +165,11 @@
             distribution, f"{self.version_info[0]}.{self.version_info[1]}"
         )
         if wheel is None:
+            import sys
+            wheel = get_embed_wheel(
+                distribution, f"{sys.version_info[0]}.{sys.version_info[1]}"
+            )
+        if wheel is None:
             raise RuntimeError(f"embedded {distribution} wheel not found")
         return wheel.path
``` 

I now need to check why this issue does not appear upstream in Poetry itself and only in nixpkgs.
