From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/crowdsec: refactor
Date: Fri, 26 Sep 2025 10:34:00 +0000
Message-ID: <446307.patch.46e2aded4f56@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307/commits/46e2aded4f56bc37fcb5e1184a5b9b20fd021004
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nicolas Mémeint <git@nicomem.com>
Co-authored-by: Jarno Pelkonen <23549925+jarppiko@users.noreply.github.com>
Co-authored-by: Yash Garg <me@yashgarg.dev>
Co-authored-by: Gaël James <gaeljames@gmail.com>
Co-authored-by: Azat Bahawi <azat@bahawi.net>
---
 doc/release-notes/rl-2611.section.md          |     2 +
 .../security/crowdsec-firewall-bouncer.nix    |    54 +-
 nixos/modules/services/security/crowdsec.nix  |  1413 +-
 nixos/tests/all-tests.nix                     |     4 +
 nixos/tests/crowdsec/data/cloudflare/ips-v4   |    15 +
 nixos/tests/crowdsec/data/cloudflare/ips-v6   |     0
 .../crowdsec/data/geolite/GeoLite2-ASN.mmdb   |     0
 .../crowdsec/data/geolite/GeoLite2-City.mmdb  |     0
 nixos/tests/crowdsec/data/hub/.index.json     | 39785 ++++++++++++++++
 nixos/tests/crowdsec/data/hub/README.md       |     7 +
 nixos/tests/crowdsec/default.nix              |     5 +
 nixos/tests/crowdsec/full.nix                 |   314 +
 nixos/tests/crowdsec/simple.nix               |    49 +
 pkgs/by-name/cr/crowdsec/package.nix          |    27 +-
 14 files changed, 40998 insertions(+), 677 deletions(-)
 create mode 100644 nixos/tests/crowdsec/data/cloudflare/ips-v4
 create mode 100644 nixos/tests/crowdsec/data/cloudflare/ips-v6
 create mode 100644 nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb
 create mode 100644 nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb
 create mode 100644 nixos/tests/crowdsec/data/hub/.index.json
 create mode 100644 nixos/tests/crowdsec/data/hub/README.md
 create mode 100644 nixos/tests/crowdsec/default.nix
 create mode 100644 nixos/tests/crowdsec/full.nix
 create mode 100644 nixos/tests/crowdsec/simple.nix

[nixlore: this patch is 3769280 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/crowdsec/data/cloudflare/ips-v4 b/nixos/tests/crowdsec/data/cloudflare/ips-v4
diff --git a/nixos/tests/crowdsec/data/cloudflare/ips-v6 b/nixos/tests/crowdsec/data/cloudflare/ips-v6
diff --git a/nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb b/nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb
diff --git a/nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb b/nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb
diff --git a/nixos/tests/crowdsec/data/hub/.index.json b/nixos/tests/crowdsec/data/hub/.index.json
diff --git a/nixos/tests/crowdsec/data/hub/README.md b/nixos/tests/crowdsec/data/hub/README.md
diff --git a/nixos/tests/crowdsec/default.nix b/nixos/tests/crowdsec/default.nix
diff --git a/nixos/tests/crowdsec/full.nix b/nixos/tests/crowdsec/full.nix
diff --git a/nixos/tests/crowdsec/simple.nix b/nixos/tests/crowdsec/simple.nix
diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/46e2aded4f56bc37fcb5e1184a5b9b20fd021004.patch
