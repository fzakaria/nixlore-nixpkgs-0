From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: compile error on aarch64-darwin
Date: Wed, 29 Apr 2026 14:12:34 +0000
Message-ID: <514738.c4344532631@nixpkgs.nixlore.dev>
In-Reply-To: <514738@nixpkgs.nixlore.dev>
References: <514738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514738#issuecomment-4344532631
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
index ebbaae3748d8..9f02224669bf 100644
--- a/pkgs/by-name/li/libfyaml/package.nix
+++ b/pkgs/by-name/li/libfyaml/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {

   configureFlags = [ "--disable-network" ];

+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace "$dev/lib/pkgconfig/libfyaml.pc" \
+      --replace-fail " none required" ""
+  '';
+
   doCheck = true;
   preCheck = ''
```

this patch fixes the problem, but it feels like addressing the symptom not the cause. Like, we really shouldn't be generating none required in the first place.
