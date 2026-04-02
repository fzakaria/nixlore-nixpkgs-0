From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 06:47:44 +0000
Message-ID: <505924.patch.8336b2731b0c@nixpkgs.nixlore.dev>
In-Reply-To: <505924@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924/commits/8336b2731b0cabe700269313487017f5d20a5ec6
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 55baba8296cf..fee538949d43 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -223,6 +223,10 @@ let
         doCheck = false;
       });
 
+      # Pinned because systemmonitor in Home Assistant 2026.3.4 still requires
+      # psutil 7.1.2 and breaks with 7.2.x (missing sbattery in psutil._common).
+      psutil = self.psutil_7_1;
+
       # internal python packages only consumed by home-assistant itself
       hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
       home-assistant-frontend = self.callPackage ./frontend.nix { };
