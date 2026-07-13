From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Mon, 13 Jul 2026 18:26:00 +0000
Message-ID: <537215.c4961250570@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4961250570
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My installation needed this diff:

```
diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
index 88a20fdc766d..59e3ecb453f6 100644
--- a/pkgs/by-name/cl/claude-desktop/package.nix
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -226,6 +226,7 @@ let
       ln -s ${OVMF.fd}/FV/OVMF_CODE.fd  "$out/usr/share/OVMF/OVMF_CODE.fd"
       ln -s ${OVMF.fd}/FV/OVMF_CODE.fd  "$out/usr/share/OVMF/OVMF_CODE_4M.fd"
       ln -s ${OVMF.fd}/FV/OVMF_VARS.fd  "$out/usr/share/OVMF/OVMF_VARS.fd"
+      ln -s ${OVMF.fd}/FV/OVMF_VARS.fd  "$out/usr/share/OVMF/OVMF_VARS_4M.fd"

       ### virtiofsd fallback paths
       mkdir -p "$out/usr/libexec" "$out/usr/bin"
```

Desktop seems to startup properly and Cowork claims everything is working when asked (it knew it was broken prior to this change).
