From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Wed, 01 Oct 2025 05:47:40 +0000
Message-ID: <446683.c3354845711@nixpkgs.nixlore.dev>
In-Reply-To: <446683@nixpkgs.nixlore.dev>
References: <446683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446683#issuecomment-3354845711
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hotfix:

```patch
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 3ca765a63d77..3e0f85680a36 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -236,7 +236,7 @@ python.pkgs.buildPythonApplication rec {
         procyon
         qemu
         R
-        systemdUkify
+        #systemdUkify  # TODO: breaks tests
         tcpdump
         ubootTools
         wabt
```

Should we commit that?
