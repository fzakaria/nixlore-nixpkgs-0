From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: don't depend on async-timeout
Date: Tue, 14 Oct 2025 03:48:30 +0000
Message-ID: <451195.c3400002783@nixpkgs.nixlore.dev>
In-Reply-To: <451195@nixpkgs.nixlore.dev>
References: <451195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451195#issuecomment-3400002783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this actually seems to break `home-assistant.tests.components.voip`.
@mweinelt Can you reproduce that?

This patch fixes it:
```diff
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 9dcbdb0cfe95..a0f79896aac6 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -45,6 +45,9 @@ let
       isal
     ];
     tesla_fleet = getComponentDeps "teslemetry";
+    voip = [
+      async-timeout
+    ];
     xiaomi_miio = [
       arrow
     ];
```
