From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Thu, 22 Jan 2026 16:57:57 +0000
Message-ID: <482749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When WiFi-based geolocation is enabled, geoclue needs to communicate with wpa_supplicant via D-Bus to scan WiFi networks. However, wpa_supplicant's default D-Bus policy only allows root access.

This adds a D-Bus policy that allows the geoclue user to send requests to and receive responses from wpa_supplicant when enableWifi is true.

Without this fix, geoclue reports "No WiFi networks found" and falls back to less accurate IP-based geolocation.

Ported from https://github.com/domenkozar/homelab/commit/4b608ef5c80f862945615d25afd8738b9370e0ba

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482749
base-commit: fdc9beeeaad0d6b69df7ea43f4503aa042933b73
