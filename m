From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stirling-pdf: update to 3.1.0 and refresh updater
Date: Tue, 29 Sep 2026 02:56:22 +0000
Message-ID: <568090.patch.383482c29ef1@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090/commits/383482c29ef1e72668f0f671bdc47c3aaa64b17f
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the full and MIT-only source hashes, npm and Cargo hashes, and the Gradle lock. Add an update script that handles both source variants and dependency sets. Fix the Linux desktop executable metadata and adapt its VM test to the v3 onboarding flow.

Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md          |   4 +-
 .../manual/release-notes/rl-2611.section.md   |   4 +-
 nixos/tests/stirling-pdf-desktop.nix          |  50 +----
 pkgs/by-name/st/stirling-pdf/deps.json        | 180 +++++-------------
 pkgs/by-name/st/stirling-pdf/package.nix      |  16 +-
 pkgs/by-name/st/stirling-pdf/update.sh        |  24 +++
 6 files changed, 96 insertions(+), 182 deletions(-)
 create mode 100755 pkgs/by-name/st/stirling-pdf/update.sh

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 3e3ea6a5a2fc..30765b840d43 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -33,10 +33,10 @@
   The native library is available as `dxvk_3`. The `dxvk_1` and `dxvk_2` packages remain available for older hardware and applications.
   See the [upstream release notes](https://github.com/doitsujin/dxvk/releases/tag/v3.0) for details.
 
-- `stirling-pdf` has been updated from 2.14.3 to 3.0.2. The default server
+- `stirling-pdf` has been updated from 2.14.3 to 3.1.0. The default server
   build still includes login, but it now has an unfree license because those
   features contain proprietary code. Users must allow unfree packages and
-  review the [upstream license](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.0.2/app/proprietary/LICENSE).
+  review the [upstream license](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).
   The MIT-only server is available as `pkgs.stirling-pdf-free`; it does not
   include built-in login. Set `services.stirling-pdf.package = pkgs.stirling-pdf-free;`
   to use it with the NixOS service.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0402d30ebb17..ad3c4e7a6bef 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -163,9 +163,9 @@
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
-- `stirling-pdf` has been updated to 3.0.2. The default server build retains
+- `stirling-pdf` has been updated to 3.1.0. The default server build retains
   built-in login and additional features, which include code under the
-  [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.0.2/app/proprietary/LICENSE).
+  [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).
   Its package metadata now marks this build unfree, so users must allow unfree
   packages and review the upstream terms. Users who want the MIT-only build can
   set `services.stirling-pdf.package = pkgs.stirling-pdf-free;`.
diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
index 4debcc213ade..e1c8b1d7e062 100644
--- a/nixos/tests/stirling-pdf-desktop.nix
+++ b/nixos/tests/stirling-pdf-desktop.nix
@@ -18,6 +18,7 @@ in
     server =
       { config, pkgs, ... }:
       {
+        virtualisation.memorySize = 4096;
         services.stirling-pdf = {
           enable = true;
           package = pkgs.stirling-pdf;
@@ -36,8 +37,8 @@ in
           memorySize = 4096;
           cores = 4;
           qemu.options = [
-            # Force qemu at 640x480 resolution
-            "-vga none -device virtio-gpu-pci,xres=640,yres=480"
+            # The v3 onboarding dialog needs a larger display.
+            "-vga none -device virtio-gpu-pci,xres=1280,yres=800"
           ];
         };
         imports = [ ./common/wayland-cage.nix ];
@@ -51,8 +52,6 @@ in
               }
             ''
           );
-        programs.ydotool.enable = true;
-        users.users.alice.extraGroups = [ "ydotool" ];
       };
   };
 
@@ -61,46 +60,17 @@ in
     server.wait_for_unit("stirling-pdf.service")
     server.wait_for_console_text("Stirling-PDF Started")
 
-    # initial login
+    # Complete the desktop onboarding and sign in to the provisioned server.
     client.start()
-    client.wait_for_text("Sign in to Server")
-    client.send_chars("admin", 0.1)
-    client.send_key("tab", 1)
-    client.send_chars("stirling\n", 0.1)
-
-    # skip telemetry prompt
-    client.wait_for_text("analytics")
-    client.send_key("shift-tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
+    client.wait_for_text("Step")
     client.send_key("kp_enter", 1)
-
-    # update password
-    client.wait_for_text("password")
-    client.send_key("tab", 1)
-    client.send_key("shift-tab", 1)
-    client.send_key("shift-tab", 1)
-    client.send_key("shift-tab", 1)
-    client.send_chars("stirling2", 0.1)
-    client.send_key("tab", 1)
-    client.send_chars("stirling2", 0.1)
-    client.send_key("tab", 1)
-    client.send_key("kp_enter", 1)
-
-    # final login
-    client.wait_for_text("Sign in to Server")
+    client.wait_for_text("Step2of2")
     client.send_chars("admin", 0.1)
     client.send_key("tab", 1)
-    client.send_chars("stirling2\n", 0.1)
-    client.wait_for_text("Welcome to Stirling")
-    client.send_key("kp_enter", 1)
-
-    # version prompt
-    client.wait_for_text("Config")
-    client.execute("ydotool mousemove -a -- 290 220") # Config button
-    client.execute("ydotool click 0xC0")
-    client.wait_for_text("Current Frontend Version")
-    client.screenshot("stirling-pdf-version")
+    client.send_chars("stirling\n", 0.1)
+    client.wait_for_console_text("Auth token saved to keyring")
+    client.sleep(2)
+    client.screenshot("stirling-pdf-desktop")
   '';
 
   # Debug interactively with:
diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index 2f0d93343153..315e43040e4b 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -509,8 +509,8 @@
   "com/fasterxml/jackson#jackson-base/2.21.5": {
    "pom": "sha256-T04r6gD/5XX17AVMB6T7w0wZVdhjXAGj6IATvyxx3v8="
   },
-  "com/fasterxml/jackson#jackson-base/2.22.2": {
-   "pom": "sha256-qMgpgr3NZOW3zIV1oEWeq1PVNagwnWlmJ0yTU241QjQ="
+  "com/fasterxml/jackson#jackson-base/2.22.3": {
+   "pom": "sha256-GZH/NYhbOJ6ynCOuMYyOymZWKRUgW97qU8cipb0bO8s="
   },
   "com/fasterxml/jackson#jackson-bom/2.19.1": {
    "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
@@ -524,8 +524,8 @@
   "com/fasterxml/jackson#jackson-bom/2.22.1": {
    "pom": "sha256-s2aqX9JpWOIwikgH5dQrFHBrABs8y/E44xuGmNwKwOw="
   },
-  "com/fasterxml/jackson#jackson-bom/2.22.2": {
-   "pom": "sha256-qTrVuEYvjVkgsShkepufI2NCtP1OcSh9qfcYf9hkLwI="
+  "com/fasterxml/jackson#jackson-bom/2.22.3": {
+   "pom": "sha256-j0mcaowBe7mHoac7kfcFwi/iTsJ3fnBVx6KpE/FLVEA="
   },
   "com/fasterxml/jackson#jackson-parent/2.19.2": {
    "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
@@ -546,20 +546,20 @@
    "module": "sha256-3hE/RTHe9Q/rEr4E5wdKj3b18+8pDPiGuQCGpOJ0Uw8=",
    "pom": "sha256-N2IPWbeJFti+VjAcczhNFdVFwOIXQxvG0Seo2IDfQH0="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.22.2": {
-   "jar": "sha256-/xZ6Yxe+FYlXBsJmaPRbiY7+QKuHgJcGWCEP4Tk9UqY=",
-   "module": "sha256-iH14W/9vlkxVSzOb8PDaAI4GGM0grePD5Wxo7SxnTp0=",
-   "pom": "sha256-0oKc/vTDDSAOBNf2UAm0sRKkY4Kq30U0ow3X+QyxZOU="
+  "com/fasterxml/jackson/core#jackson-core/2.22.3": {
+   "jar": "sha256-ilARJqOFslhBkV2DlQj4pm4qDbyKZwnQVe87PoUrCUw=",
+   "module": "sha256-Wb6ia6QiWSDtkhIj0agzZkf5Uj94Cq72NP+bKKxs4ic=",
+   "pom": "sha256-vHTBiyTz67/UJ0Hysps37KmyXlEub6et139pc87lC/E="
   },
   "com/fasterxml/jackson/core#jackson-databind/2.21.5": {
    "jar": "sha256-UHQYwPr9OLKyz7cEUhYw2mE6jkzIOBGVpvQYAXiD4sA=",
    "module": "sha256-kg4qAhGjH1TS5+Tv/cWA0Cw0Eqb+/bYyqAVOYMR1g4E=",
    "pom": "sha256-cu7sNq3UbNfRhf7YkmXNuXp/wFzzQTzipZRA7+GCOhI="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.22.2": {
-   "jar": "sha256-0NoUwSsWtdVHGaoXLYO1Qv9Kvriw+320dv3ozuznYMo=",
-   "module": "sha256-oewlrdzD9dWqro9wK9cpJqtXUxcOiksdnJAkzpAkAKI=",
-   "pom": "sha256-qQOqxCIXJXgzQcjH0wzO5DwbWvZ/8BMl0sW8iG0AlB8="
+  "com/fasterxml/jackson/core#jackson-databind/2.22.3": {
+   "jar": "sha256-VW21Q54gYRQ0YEP2jSAEl9yWoLymKjYKgXhAkuvQ4Kk=",
+   "module": "sha256-HoaGa0IAavelXx8YCM/LuHo6KSoi85ChXTn4//uwsK0=",
+   "pom": "sha256-J6XGZXuVXQiNr1hvK+l2kiTjNhirT0RoKhs27Zj3uQQ="
   },
   "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.5": {
    "jar": "sha256-wmFDrFUD/VRb1ekGP0WiSZvomXFVmHXkfMho75NZ0Qs=",
@@ -1404,20 +1404,12 @@
    "jar": "sha256-N89xuvcHBBy0lINMVZrRK2MfXHdHyATsGVmLwODwEWI=",
    "pom": "sha256-NatW+KRoqIwJ1N2xH1WFjsHr5qf76NwX+eRFahMKNC0="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java10-shim/20260313.1": {
-   "jar": "sha256-g/4ELthSEb7OG18vCcd4gC9RyqMDYXfClwUzLyGhCes=",
-   "pom": "sha256-3VrKPAE4GJzn0NiVipIDLqsaQzV1q9Fc5m54JSPcJu8="
+  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20260924.2": {
+   "jar": "sha256-IvLW1r7srmJwy7kW02a2bsj9ew5hqXfP0nxvtK4fthA=",
+   "pom": "sha256-Zs2UWF3lP1z4PlIjvDIrryfDj36aUv6m9kki9iu3BBI="
   },
-  "com/googlecode/owasp-java-html-sanitizer#java8-shim/20260313.1": {
-   "jar": "sha256-lopOpttTlboBGYAxx8QzHz2S4Cl3lJUIL5IGRgMzd9s=",
-   "pom": "sha256-qfMnhpXnv92mQUJKTOMVogx9zk0GyJYkegAfbBtD7Os="
-  },
-  "com/googlecode/owasp-java-html-sanitizer#owasp-java-html-sanitizer/20260313.1": {
-   "jar": "sha256-R4ALLb5Bn3rOJSV31SR/CWnT/vP1BDkE+ndbKJRhoQo=",
-   "pom": "sha256-TXSg0CuAtbxUzz9mSFfIms0BXdTBE0aOYx387ihX/aI="
-  },
-  "com/googlecode/owasp-java-html-sanitizer#parent/20260313.1": {
-   "pom": "sha256-Lx5FHq7B8rCVPKpVQo2Tw5/odERUdQ0M/cfBQH5kYmY="
+  "com/googlecode/owasp-java-html-sanitizer#parent/20260924.2": {
+   "pom": "sha256-MH2rH0YXBwZu/2kzl5VPdWLGUuSwOjsNxLFcYPjWLg8="
   },
   "com/h2database#h2/2.3.232": {
    "jar": "sha256-ja5i0i24mCw9yzgm7bnHJ8XTAgY6Z+731j2C3kAfB9M=",
@@ -1580,6 +1572,21 @@
    "module": "sha256-Ga53+vajqiZToSngdQnZpqOUBXTnN0y974WQ1F67u7w=",
    "pom": "sha256-KvYcD/OwdddoPSWvRKu4Xb30KQwh1gyVhJuUxGIjJgc="
   },
+  "com/stirling#stirling-office-convert-legacy/0.2.2": {
+   "jar": "sha256-9XsXwUyRMY4nwQnkYpVbwE1k/T1nxueaUAc+hjQl/jc=",
+   "module": "sha256-rpxLboAEeGyk5XEufLKRtMN4O5Hqi4qYBTNAVg6x2I4=",
+   "pom": "sha256-MZ8ZhCshCYsjosQkBx8+QZ/7CyMFd7J17VJyTFgmyyo="
+  },
+  "com/stirling#stirling-office-convert-topdf/0.2.2": {
+   "jar": "sha256-IQ4hLdE0VZgIDvFCxT+7qAXLg9vtFQ+glwUFuykN90E=",
+   "module": "sha256-QpEtUeUEpAg/7E+GAjT2ywH24fKBwLN44BUAl3Z9cvU=",
+   "pom": "sha256-7P5kdSv27xNx984Es88QPZc5PypL1NwQ6VWLiq7y9sw="
+  },
+  "com/stirling#stirling-office-convert/0.2.2": {
+   "jar": "sha256-eeZ/aYQwlc/FV/PLBAvww0SJ7lH4a4Favw+vW9i0egw=",
+   "module": "sha256-4BGv7pXGfsZJGyizXEL3DSZVZAtr5HnAYhB0tyPsDWE=",
+   "pom": "sha256-pcdo/F29vwuVl9b/4077Req+vsTeFdcEtu7YHPj1mrw="
+  },
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
@@ -1830,24 +1837,13 @@
   "io/dropwizard/metrics#metrics-bom/4.2.15": {
    "pom": "sha256-jeCq6KvWprh1x3JJoC2oHVFOTaKIBG/6+OFYEaPywp8="
   },
-  "io/dropwizard/metrics#metrics-bom/4.2.26": {
-   "pom": "sha256-ZGd387NHb4vMfeJlHRvEp/FviRQuvd1+d8/5Ek3Dyhw="
-  },
   "io/dropwizard/metrics#metrics-bom/4.2.39": {
    "pom": "sha256-ZQuLWCuHsIFW6rsLef3iEZPmtrW5w78wOBUJ93jgt/8="
   },
-  "io/dropwizard/metrics#metrics-core/4.2.26": {
-   "jar": "sha256-lpH+iY3U+lpGZ7aU4un5ymg3wekG9XYnQjEhzyVSYW4=",
-   "pom": "sha256-Gz81mMS/0+6oWBbJbaveslDJ3lLwEXMi21NtlbGlw0c="
-  },
   "io/dropwizard/metrics#metrics-core/4.2.39": {
    "jar": "sha256-zHsTUs2Ad5dLcLPjZcTxOqk/V4bOHepTi+VFHtI2AMk=",
    "pom": "sha256-/w/2X9kfnel5jPfSpDQNfSBuJ9QoaXufMNkpigwtJPY="
   },
-  "io/dropwizard/metrics#metrics-json/4.2.26": {
-   "jar": "sha256-1NemDggdJr8RZD9Jo0XSFxdU0rLnfljOOH+NGTLleBA=",
-   "pom": "sha256-dU0lvmxSsGNNfDue3uPn2N8ULgOVvkzgd0mWcxVnpwA="
-  },
   "io/dropwizard/metrics#metrics-json/4.2.39": {
    "jar": "sha256-hyaxWv/WGZKk7NDtHcOTZ4J4Hn+g/cR74E0zj5NB3UY=",
    "pom": "sha256-mwC9VXJ4Dx7ozUJLGpQNwCIRsRC7sQ67iQT6augON9s="
@@ -1855,9 +1851,6 @@
   "io/dropwizard/metrics#metrics-parent/4.2.15": {
    "pom": "sha256-R5JYxO8ApkgjX/xVwl+KHSO4d6pX9dOSO1fUZ35AKKc="
   },
-  "io/dropwizard/metrics#metrics-parent/4.2.26": {
-   "pom": "sha256-5itU9ry9xaF6LNVc/xtLJCz94b8vdb8e64d/1P88oBE="
-  },
   "io/dropwizard/metrics#metrics-parent/4.2.39": {
    "pom": "sha256-xNH0i1qpJHy9Agm3SkR2Z5tlNxQa94q3zOya4aiKXyY="
   },
@@ -2273,6 +2266,9 @@
    "jar": "sha256-3T6KE6LWab+E+42DTeNc5IdfJxV2mNIGJB7ISIqtyvc=",
    "pom": "sha256-A84HonlsURsMlNwU/YbM3W44KMV5Z60jg94wTg0Runk="
   },
+  "org/apache#apache/16": {
+   "pom": "sha256-n4X/L9fWyzCXqkf7QZ7n8OvoaRCfmKup9Oyj9J50pA4="
+  },
   "org/apache#apache/18": {
    "pom": "sha256-eDEwcoX9R1u8NrIK4454gvEcMVOx1ZMPhS1E7ajzPBc="
   },
@@ -2357,6 +2353,13 @@
    "jar": "sha256-aeXJ+jXaelGl/SCZ3+VqLY0yzyM+L213DnlhRkQCY/Q=",
    "pom": "sha256-fKg7JwnB56ngO1ds1BQiGQN5SJqAhm5UL4yLlVQRoqo="
   },
+  "org/apache/commons#commons-math3/3.6.1": {
+   "jar": "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=",
+   "pom": "sha256-+tcjNup9fdBtoQMUTjdA21CPpLF9nFTXhHc37cJKfmA="
+  },
+  "org/apache/commons#commons-parent/39": {
+   "pom": "sha256-h80n4aAqXD622FBZzphpa7G0TCuLZQ8FZ8ht9g+mHac="
+  },
   "org/apache/commons#commons-parent/42": {
    "pom": "sha256-zTE0lMZwtIPsJWlyrxaYszDlmPgHACNU63ZUefYEsJw="
   },
@@ -2540,6 +2543,10 @@
    "jar": "sha256-ZJe6FcHLpwYqpxZhqNd20yGx+Zi7K/oZtX1+NWBjgfE=",
    "pom": "sha256-UW09yBwq1j1a+s1rTb5TfeS3wyZ4HnDs7sVLAQemyhk="
   },
+  "org/apache/poi#poi-scratchpad/5.5.1": {
+   "jar": "sha256-JMP0B+/1F0MtXP1WKLa4oJH5TB27dIE4RZm1oPvu3rk=",
+   "pom": "sha256-nSB4HfCaSDLw3cvYfxh5GuL1RW9xSv/ZqKay6zF2vmU="
+  },
   "org/apache/poi#poi/5.4.1": {
    "jar": "sha256-2lq/QtpGBMWnvKOJVq9unW8ZbZttTLfqvuT0gLWA1QU=",
    "pom": "sha256-qoJN6gLaJ4G7a4PhqIChchDewAtdHCWSBuKIFKEJnog="
@@ -3190,6 +3197,10 @@
    "module": "sha256-8lxAv6Usi3tCXVdqiPMQ9kMmFtYrpYkyA/on37yfAl4=",
    "pom": "sha256-CKAoVuSHyTV/mynjh0X4roBYSBEectFarQNSM48WMuE="
   },
+  "org/junit#junit-bom/5.14.4": {
+   "module": "sha256-il6Y0THefXqtse6Iv9htZuYqfC4qQHSjskmLA9I262Q=",
+   "pom": "sha256-Vwbo8poKB/Vu+76koGcHk0FBlLuNJNgUO6Hnh6LzKFY="
+  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -3490,10 +3501,6 @@
    "module": "sha256-BWbzrij/gW5oNkc2w5s4RxXqE3tyIXwRJOzv4qPDdiQ=",
    "pom": "sha256-AVb6cRO+cu6/NI3E8orgclxeKnDz1E4juMDrdn8Cp2k="
   },
-  "org/springframework#spring-framework-bom/7.0.7": {
-   "module": "sha256-6apmYMEqVIBrM6sgp+h1Zd5Aq30HXHceyV2v6FAuNJU=",
-   "pom": "sha256-eXzUb/4oYGqLqEW0jslgo3irKX3BpFBmgedJ5yLsybA="
-  },
   "org/springframework#spring-framework-bom/7.0.8": {
    "module": "sha256-CBkxVO4ITx/m/wahmCue3Cf8wml7YqMEzjPM/DG1FHs=",
    "pom": "sha256-0baXDVexEnd9Q2+5YF2IodPm9o6u85h1xMInMLpVdGI="
@@ -3947,11 +3954,6 @@
    "module": "sha256-1vjhRDAlJfsuUzzHEEj3+gOQy94TNxIwCAa0+pPk1Lc=",
    "pom": "sha256-iX3dEztNAwpM3hCb1ak6bDLAdEb1MAaM9IsGJokeJ2U="
   },
-  "org/springframework/security#spring-security-core/7.1.0": {
-   "jar": "sha256-+M7M6eZduf6epCypKwTW5OQyD/nUkqpgt1NxbqOXJiw=",
-   "module": "sha256-asBj/koe5Whre4pnkjpiO+AUo3aEU1+f7mswldrSA14=",
-   "pom": "sha256-9fQrZOsL5JgccbycGs/Wme1PxAQcnoLk16IUKlrsQ3M="
-  },
   "org/springframework/security#spring-security-core/7.1.1": {
    "jar": "sha256-mKUBG6p43zb7GE5s4OjghsqaZPzdjxYcCpZHWjoJB70=",
    "module": "sha256-qxvsVf8QPDJafCrfjIuSSsbcuN+hlkPGyWvYlkYrXOw=",
@@ -3982,11 +3984,6 @@
    "module": "sha256-CVvOlxiavBz3hDoOvDB4ab3ZjJo/mzKPjI6C0xkPWRs=",
    "pom": "sha256-ibcTcq5XpugfVwsov0k82mo9yd2KPgtd5u3V6QqWUjM="
   },
-  "org/springframework/security#spring-security-saml2-service-provider/7.1.0": {
-   "jar": "sha256-3IaOe8W2fJLJx+OjqLbRbYTA6R9ukgi3rstw6jeB4o0=",
-   "module": "sha256-BUR3gPx+LSN9XsU4bN6TEpPEucV3GKT2n1bCS9ECyvs=",
-   "pom": "sha256-OC4dI8X6KgvYwyYlJH8GnoHL20ZP6sDcBo5aLRqp18k="
-  },
   "org/springframework/security#spring-security-saml2-service-provider/7.1.1": {
    "jar": "sha256-oscdRgvvtefzdz+4rXmJKqJTF211wQmtjNWif4OGmws=",
    "module": "sha256-dwQEQCV6rqaszbVMmzVYTMoFJMGw+kZcEcCUvEvQjbE=",
@@ -4317,46 +4314,24 @@
   "net/shibboleth#parent/11.3.5": {
    "pom": "sha256-eiTicASF7qCHNw8dym/gKR14k9OMEaq/6Xd4T9k7gIw="
   },
-  "net/shibboleth#parent/17.2.2": {
-   "pom": "sha256-jnM2B9XNkag3PqC0aOsb1C7wG14iBMMZMJmkljSwvXo="
-  },
   "net/shibboleth#parent/17.2.3": {
    "pom": "sha256-JCSTm5J8bRGgZYtNC298JKEyBT6TpkW5MIGvkLHhs/4="
   },
-  "net/shibboleth#shib-networking/9.2.2": {
-   "jar": "sha256-6P85XsE1gyHDBZOxdD2Zfsq5hTwLj9Qf0XPRV5XdesY=",
-   "pom": "sha256-tTWSE7IwXQEFHDndMHt93ZAoWhpPvdI+1Jfv6tXod3c="
-  },
   "net/shibboleth#shib-networking/9.2.3": {
    "jar": "sha256-zKHVO1pb+rITIO1o7nfF4Ph69TdT1pcRpSr4fM7ZSGE=",
    "pom": "sha256-0ad1JzZ0stHi5WLR5OWASiAXy4a9OfH7PVuVDcVQE6M="
   },
-  "net/shibboleth#shib-security/9.2.2": {
-   "jar": "sha256-qlSRqirxP021PlJ7rcbs8GVk0ofo9ofxlgjpuC7MSDM=",
-   "pom": "sha256-qraCjTNrCWQSJBwr53NS2xHrG1anJ58MgoXfmjuOuOg="
-  },
   "net/shibboleth#shib-security/9.2.3": {
    "jar": "sha256-RsU8SKbhkw8UWt1/Ze1Rq5Jz3p49x0a4Ll1pXSW7C6g=",
    "pom": "sha256-rQaBykfrXZ1Zdy0WbYom1HouYmcZ8cK3zMJKDi9KWqA="
   },
-  "net/shibboleth#shib-shared-parent/9.2.2": {
-   "pom": "sha256-nwKDdTHEcVNeapF1KVPezldwQn2u/H6mhDZY5Z9Czk4="
-  },
   "net/shibboleth#shib-shared-parent/9.2.3": {
    "pom": "sha256-p7uLcY3zrS5SHGvhKWY/4o8Zj//cMJ/g+9kHLucPXH0="
   },
-  "net/shibboleth#shib-support/9.2.2": {
-   "jar": "sha256-OI9SQkuPz58j5D3Z7nF12kmmTjlVOZcEy4BkCqCwxsc=",
-   "pom": "sha256-V86Y+KZhqmKQApNoKLBhRc8p1bkXcwscoSCjzjrHQ6Q="
-  },
   "net/shibboleth#shib-support/9.2.3": {
    "jar": "sha256-xo9WaNI6owoqW2ct0DtGiCuwzhGFzwIkDEyZ7um9lLA=",
    "pom": "sha256-kSaJW6uEWyIup5PPMpJ2I8Im6Tc/AaFQLSUYkkoO2fU="
   },
-  "net/shibboleth#shib-velocity/9.2.2": {
-   "jar": "sha256-U6HdXQUzcFN39kVfjoqs6R1BKEZ+cVXG3ay9lxU7db8=",
-   "pom": "sha256-qCl680Wt1nkKIxrnx5dv4UefAgYY+Ik0GwK9BcgfdA0="
-  },
   "net/shibboleth#shib-velocity/9.2.3": {
    "jar": "sha256-QvD8PFPq4LfSQbbnxaTHghAMeP5n01J8HfZ7pROoMMg=",
    "pom": "sha256-cQjv5Wf2cJy0wYWBXNvkPQGCRny9Vl9ulBFg3WqB2yE="
@@ -4364,26 +4339,14 @@
   "org/opensaml#opensaml-bom/4.3.0": {
    "pom": "sha256-TfzHzZaiZFxuKN+fFm8OWysaRKoQmzEAzbDuF+AeAtI="
   },
-  "org/opensaml#opensaml-core-api/5.2.2": {
-   "jar": "sha256-BjEZdOGbFk7n6St6/GK7aZMEu7CHsy6D+ghPeatXb+s=",
-   "pom": "sha256-tFBZk+av1zKRn1RU4SOjEUl1ao5JKOzVM3ayBlVUyWA="
-  },
   "org/opensaml#opensaml-core-api/5.2.3": {
    "jar": "sha256-QO0l8Ikt+4M6orkXvSvh4Qy3x4jvsydrZrGTOLgMKfY=",
    "pom": "sha256-JOJWaR1sF5V0ro8GPcEKask20zpR0CF8UFHcq+smlpw="
   },
-  "org/opensaml#opensaml-core-impl/5.2.2": {
-   "jar": "sha256-5lW4HVIt/813HFSTw3RiZHvuXFOvlJUX/PLPIFb1peQ=",
-   "pom": "sha256-ctS2dyWJba2vNm+Oupj1sVtHilznrmY1fe0dVI/mKag="
-  },
   "org/opensaml#opensaml-core-impl/5.2.3": {
    "jar": "sha256-r4YERig3p5MdRojMyjQE2zJe96v/enCjYgapxN1/6VM=",
    "pom": "sha256-TyLO+Sf2RWQgpTEzpYbRPxsdwPtSNIy+XLFanIFLJdU="
   },
-  "org/opensaml#opensaml-messaging-api/5.2.2": {
-   "jar": "sha256-PYSSzrhFGv1AFNpCBjbFoyY2PdJc3/fXcZ0/YKHhTFw=",
-   "pom": "sha256-5nRTB+IGkabuY/qDY0HW6e4peNVJ+XB5KeOh9D5PGE8="
-  },
   "org/opensaml#opensaml-messaging-api/5.2.3": {
    "jar": "sha256-U+mjQ6/N79+q1Jh9Y1mKIoTBv5i5l2HIuuoaacL3680=",
    "pom": "sha256-VXpQD8VkgAG9hh9CHcqmAQiNkQ1gBiJ5027guO7lV1I="
@@ -4391,16 +4354,9 @@
   "org/opensaml#opensaml-parent/4.3.0": {
    "pom": "sha256-Xp2y8tw5OINadvUzSZfXnIeBURyLaMH232s4QwaQAxk="
   },
-  "org/opensaml#opensaml-parent/5.2.2": {
-   "pom": "sha256-0lziPWew777jWr2xAiaz2woaVP9wMkQxcnkjYO6R5gw="
-  },
   "org/opensaml#opensaml-parent/5.2.3": {
    "pom": "sha256-tuwdjJo6zg7/FiwRsRpuE76z4FiBCy7XtIF9f5PZs+4="
   },
-  "org/opensaml#opensaml-profile-api/5.2.2": {
-   "jar": "sha256-iB00z4xgFGvjrvbEEOifeXvITM2vyWosQx5oQibEg1s=",
-   "pom": "sha256-fyKfkpTDogGKQegQnTTq3BuZdBnfI8z4HbpGMDHYtMI="
-  },
   "org/opensaml#opensaml-profile-api/5.2.3": {
    "jar": "sha256-PBUOLbHe5om3dsYE1gGtzAYNAwXG6r/6F/ITUJ9Vh/g=",
    "pom": "sha256-F4X1Lxg4/1hQabea8OAqK+XdijSRAdFBUn4LSMfS6ME="
@@ -4408,10 +4364,6 @@
   "org/opensaml#opensaml-saml-api/4.3.0": {
    "pom": "sha256-hrUKkkxqSM1wzsy+3khWt4PS+uJUWQkK///VY860nV8="
   },
-  "org/opensaml#opensaml-saml-api/5.2.2": {
-   "jar": "sha256-NFn2o66kc97QgWl3PkQP43UqQdj8/7c6rkxdxGvGWBU=",
-   "pom": "sha256-GO6bZSEe2+Ob9vkoHh90iVHGNg1Hga37RKDgMrpOnIk="
-  },
   "org/opensaml#opensaml-saml-api/5.2.3": {
    "jar": "sha256-zOcleOyN9d0Yy3HIi7qJvRlsZAKBwZnOh14qpEFU+T8=",
    "pom": "sha256-Q3r59MRFkZSnX27PtAqJiVUmGCN49U5x7ZFdqAkAqgk="
@@ -4419,66 +4371,34 @@
   "org/opensaml#opensaml-saml-impl/4.3.0": {
    "pom": "sha256-xXkdPjmSgcUM688VsRD0di1o8N4t7N8toHpQb21PndE="
   },
-  "org/opensaml#opensaml-saml-impl/5.2.2": {
-   "jar": "sha256-ui4+tpJLe2dNpdvvfRoy0enA1AsulpieuIoo6SKDSNc=",
-   "pom": "sha256-i0HNRc+NKCWEw0P65KrWVVq2jbwrq3cseIj7VU79sEs="
-  },
   "org/opensaml#opensaml-saml-impl/5.2.3": {
    "jar": "sha256-nwQiHhctxCb5D7OHPQFIoHRO2/nno33n7g5qNPe3RYE=",
    "pom": "sha256-RSjFctt8d3gcOnYEwLuej1W33ucHckaWPRXyFE8Zi58="
   },
-  "org/opensaml#opensaml-security-api/5.2.2": {
-   "jar": "sha256-omdZ7msjnkNibTQ5ukh0h+3nfy4jz1IgJUAoXkOytW0=",
-   "pom": "sha256-vC3Nio7bhC4zVPuw9a6tLtVR56D84RiL2zdhnULEv/A="
-  },
   "org/opensaml#opensaml-security-api/5.2.3": {
    "jar": "sha256-IFP5rh83qHz5QRfqYTlQgOs+xxxjGqcd0qbDht2P868=",
    "pom": "sha256-E/gRdJaqKqLdorqGWO5D4av2IRRfWJfBWkAO8yBjyhc="
   },
-  "org/opensaml#opensaml-security-impl/5.2.2": {
-   "jar": "sha256-vObMsy7FjBRD0UEpT6N6G9+zAaqlZ0xZlO+30BiN/Ns=",
-   "pom": "sha256-nbVuzzJYkdJUzUJ9UlDbwgnc7+7f4XeJUvmbSfSl4Io="
-  },
   "org/opensaml#opensaml-security-impl/5.2.3": {
    "jar": "sha256-IcxMxzVR9N7SLoOQKGuaQgK0jFBUSYvNJj85PzDUQaE=",
    "pom": "sha256-t2kABt9GK0D6pSSG6P1lZ0saHaIUyKsWJNClaQ0m5Uo="
   },
-  "org/opensaml#opensaml-soap-api/5.2.2": {
-   "jar": "sha256-5LNNoGDs0CpgH9EIyjpc4N27XJ4hUh1gO/1Ij2iSFQg=",
-   "pom": "sha256-XDPXBtcVFsH5hxKbBnQwcKi2uq/ZwNRvmnTN2VFXIxU="
-  },
   "org/opensaml#opensaml-soap-api/5.2.3": {
    "jar": "sha256-G1A94n4nW76QFLTVA86AqLjc/LDEf/+eSPFLBcsniKs=",
    "pom": "sha256-0GvF2MRJskcSHYXojwlUYxG9G7C1bVKhJxP6R0PesUo="
   },
-  "org/opensaml#opensaml-soap-impl/5.2.2": {
-   "jar": "sha256-k2fN4Im0MEGpn2BfJRWxKDlhi9qnCywS8WsrrJVYX/0=",
-   "pom": "sha256-5O/x4XpAFRUuq1jHa6Gw5RQRw0/nkjyAyaTJncJveKI="
-  },
   "org/opensaml#opensaml-soap-impl/5.2.3": {
    "jar": "sha256-tqOLBHQUAd6LaXync/IA7bJCE0fh6wqiIDVVltVnW/k=",
    "pom": "sha256-AIeqPI3ew9wKmiDWaJoKE4zpRBD3Me3Pe3bUbIzQC+0="
   },
-  "org/opensaml#opensaml-storage-api/5.2.2": {
-   "jar": "sha256-Yl+uG7RdHtj47mqRdiGt3k9qWA5Ue96upAQg09sjnHA=",
-   "pom": "sha256-++FItfEbebd4zhoYnKlsU5RZ++pRw2ZDenFld/xT3x8="
-  },
   "org/opensaml#opensaml-storage-api/5.2.3": {
    "jar": "sha256-B0AtuIgMfacUPFfxwuo88I4egOFHDYZAni21bh0/sCo=",
    "pom": "sha256-erURp+1TuCsHZNLtEida8RxhKjl3VVzGVo5VsMj0LK8="
   },
-  "org/opensaml#opensaml-xmlsec-api/5.2.2": {
-   "jar": "sha256-ps4kZF5R+nIMfJauBJrWsxs62ZmB1nmY3SmewsR+nK8=",
-   "pom": "sha256-3ZvPLzmUyohiNxQZe074oFiff2EyVQ5lE0wb8ctpU/Q="
-  },
   "org/opensaml#opensaml-xmlsec-api/5.2.3": {
    "jar": "sha256-NAHp4wn9Fw9LnqDY/Gi1t3jCN0v2VDcTeLziGVLWxrk=",
    "pom": "sha256-CiuxHnNBFeEmh59TM6NnyGEEfoPHlALhAiN7Ycq/YOM="
   },
-  "org/opensaml#opensaml-xmlsec-impl/5.2.2": {
-   "jar": "sha256-youO2A2wg9hQQGUfX2xGh2BM5NFPDsx7WfVltyPV+ns=",
-   "pom": "sha256-LIpIOM7YXlO+cJAJlIwc13/m/mvToee6b+NyVSYgG+I="
-  },
   "org/opensaml#opensaml-xmlsec-impl/5.2.3": {
    "jar": "sha256-zGf8G9nLQ1zb50g+8EUTyDzJYZowFcBK1Bu2zA625o4=",
    "pom": "sha256-aYh0tPhNKAgmbYUseeXqnBmNx7TFN3kCOYcXHV3lZNg="
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 489d2b6cda7f..9d8d90b54425 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -23,7 +23,6 @@
   openssl,
   webkitgtk_4_1,
 
-  nix-update-script,
   nixosTests,
   stirling-pdf,
 
@@ -71,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     "stirling-pdf"
     + lib.optionalString isDesktopVariant "-desktop"
     + lib.optionalString (!isDesktopVariant && !withAdditionalFeatures) "-free";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
@@ -79,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash =
       if withAdditionalFeatures || isDesktopVariant then
-        "sha256-YhXyEFGWL3Z6vJadxK5asZe30OTQpRU6htTvd+/NYdA="
+        "sha256-u6/OpRTym9SHZZVi4I/aKoH9hq8YEGbg4rz0/bxmLuo="
       else
-        "sha256-T+3PbRluwjjQi+RoISciG/pWLgu56ld5ATa93UkgKLc=";
+        "sha256-GKky6Z/cu7NLuEk/f963zg1U5QwzxbqPEXzSdLmvqhA=";
     # The public cache must not distribute directories under the upstream
     # User License when building the MIT-only server.
     postFetch = lib.optionalString (!withAdditionalFeatures && !isDesktopVariant) ''
@@ -132,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "stirling-pdf-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-UQfkdERCa2Bl+E+yXJCzW98wL01+f6IE5A+QQ/iQtLk=";
+    hash = "sha256-N3Af1XbFkSnA2xVb+hm08TJiMpas01r+qxFZbMeFmZ8=";
   };
 
   cargoRoot = "frontend/editor/src-tauri";
@@ -146,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       cargoRoot
       ;
-    hash = "sha256-dSk5zpMvY5qZ82TxRPOk/siicaPSTUyHm6Z6FuJzSqw=";
+    hash = "sha256-HLC1nknDiN4Gzws6cu3lV3zo2vzeoTyqu4qsiq3688c=";
   };
 
   mitmCache = gradle.fetchDeps {
@@ -266,7 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
   }
   // lib.optionalAttrs (!isDesktopVariant && withAdditionalFeatures) {
     # this being optional makes the auto-update PRs always put stirling-pdf in the title
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
@@ -283,7 +282,8 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       else
         lib.licenses.mit;
-    mainProgram = if isDesktopVariant then "stirling-pdf" else "Stirling-PDF";
+    mainProgram =
+      if isDesktopVariant && stdenv.hostPlatform.isDarwin then "stirling-pdf" else "Stirling-PDF";
     maintainers = with lib.maintainers; [
       tomasajt
       staticdev
diff --git a/pkgs/by-name/st/stirling-pdf/update.sh b/pkgs/by-name/st/stirling-pdf/update.sh
new file mode 100755
index 000000000000..49ee93e20bb8
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+# The default package contains upstream's unfree login code. nix-update
+# evaluates it while regenerating the Gradle dependency cache.
+export NIXPKGS_ALLOW_UNFREE=1
+
+old_version=$(nix-instantiate --eval --raw -A stirling-pdf.version)
+nix-update stirling-pdf --use-github-releases --src-only
+new_version=$(nix-instantiate --eval --raw -A stirling-pdf.version)
+
+if [[ "$old_version" == "$new_version" ]]; then
+  exit 0
+fi
+
+# The free server fetches a filtered source tree, so its source hash differs.
+nix-update stirling-pdf-free --version skip --src-only
+
+# Regenerate the npm and Cargo hashes and the shared Gradle dependency lock.
+# gradleUpdateScript resolves both feature sets and all JPDFium platforms.
+nix-update stirling-pdf --version skip --no-src
