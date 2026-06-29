From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.weather-radar-card: fix loading
Date: Mon, 29 Jun 2026 12:54:39 +0000
Message-ID: <534997.c4832828224@nixpkgs.nixlore.dev>
In-Reply-To: <534997@nixpkgs.nixlore.dev>
References: <534997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534997#issuecomment-4832828224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the image is in the same directory as the the js files but it would be relative to the current open page in HASS which has varying levels of directories. I tried this change which does not work and realized the most feasible solution is an absolute path:

```diff
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index 3cbdb19ab8f9..2dce15c90523 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -17,8 +17,9 @@
   };

   postPatch = ''
+    # fix asset loading by using a relative path
     substituteInPlace src/radar-toolbar.ts \
-      --replace-fail "/local/community/weather-radar-card/" "/local/nixos-lovelace-modules/"
+      --replace-fail "/local/community/weather-radar-card/" ""
   '';

   npmDepsFetcherVersion = 2;
```
