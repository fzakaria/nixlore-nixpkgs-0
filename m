From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: 26_10 database dep hashes
Date: Sun, 25 Jan 2026 11:10:42 +0000
Message-ID: <483598.c3796451640@nixpkgs.nixlore.dev>
In-Reply-To: <483598@nixpkgs.nixlore.dev>
References: <483598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483598#issuecomment-3796451640
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried running the `updateScript` and it seems that we *are* missing some dependencies:

```diff
@@ -262,6 +262,17 @@ let
         stun
       ];
     };
+    erlydtl = builder {
+      name = "erlydtl";
+      version = "git";
+      src = fetchFromGitHub {
+        owner = "erlydtl";
+        repo = "erlydtl";
+        rev = "aae414692b6052e96d890e03bbeeeca0f4dc01c2";
+        sha256 = "00p194jgmvzqza7xr7fdm2n091ymkyy66aj4gc82n0kzdlh03vbm";
+      };
+      beamDeps = [ ];
+    };
     eredis = builder {
       name = "eredis";
       version = "1.7.1";
```
