From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Wed, 07 Oct 2026 11:26:49 +0000
Message-ID: <569588.c6036933205@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-6036933205
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I just checked and I couldn't download these files with the `--user-agent Alterabot/1.0` curl option... Here's what I tried:

```diff
diff --git i/pkgs/by-name/qu/quartus-prime-lite/quartus.nix w/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index c87343591a8c..6fe836d3a99f 100644
--- i/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ w/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -142,6 +142,10 @@ stdenv.mkDerivation (finalAttrs: {
       fetchurl {
         inherit name hash;
         url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
+        curlOptsList = [
+          "--user-agent"
+          "Alterabot/1.0"
+        ];
       };
   };
 
```

@Mop-u please tell me if I did something wrong.

Anyway, I think this justifies further the path taken at [the `requireFile` PR](https://github.com/NixOS/nixpkgs/pull/570140).
