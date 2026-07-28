From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 12:21:47 +0000
Message-ID: <535649.c5104076133@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5104076133
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the more correct fix would be something like this:
```diff
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 966ddd396e11..b6ee65c56676 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -46,7 +46,7 @@ let
         concatStringsSep " " value
       else
         value
-    ) settings;
+    ) (lib.filterAttrs (key: value: value != null) settings);
 
   resolvedConf = settingsToSections { Resolve = transformSettings cfg.settings.Resolve; };
 in
```

(potentially keyed on just `DNS`/`Domains`/`FallbackDNS`)

We do filter null values in other places where we indirectly call `utils.systemdUtils.lib.settingsToSections` for similar reasons. `settingsToSections` interprets `null` the same as empty string (see the code for that part: https://github.com/NixOS/nixpkgs/blob/e9eeadbc754a038b54a7927e150c43f3fd387be5/nixos/lib/systemd-lib.nix#L344-L373), that may not always be desirable.
