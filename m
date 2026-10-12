From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/firefox_decrypt: use Firefox ESR
Date: Mon, 12 Oct 2026 02:03:36 +0000
Message-ID: <573047.patch.0b1266e19d36@nixpkgs.nixlore.dev>
In-Reply-To: <573047@nixpkgs.nixlore.dev>
References: <573047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573047/commits/0b1266e19d36a7707c1a8d58b800b17386ca7501
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has the new rust logins.db backend disabled, which is enabled for
non-ESR builds by default.

Alternatively, we could explicitly disable the backend via prefs. But
there's also a OCR issue with the tesseract mode 11 where the test fails
to recognize Remove button (mode 12 works), so it seems easier to stick
to ESR for now.
---
 nixos/tests/firefox_decrypt.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/firefox_decrypt.nix b/nixos/tests/firefox_decrypt.nix
index afc3bfaf485c..c53a3ecb12db 100644
--- a/nixos/tests/firefox_decrypt.nix
+++ b/nixos/tests/firefox_decrypt.nix
@@ -11,6 +11,9 @@
     {
       imports = [ ./common/x11.nix ];
       programs.firefox.enable = true;
+      # firefox_decrypt does not support the newer logins.db storage yet.
+      # https://github.com/unode/firefox_decrypt/issues/124
+      programs.firefox.package = pkgs.firefox-esr;
       environment.systemPackages = [ pkgs.firefox_decrypt ];
     };
 
@@ -30,7 +33,7 @@
         "password": "".join(random.choices(string.ascii_letters + string.digits, k=32)),
     }
 
-    machine.execute("firefox about:logins >&2 &")
+    machine.execute("firefox-esr about:logins >&2 &")
 
     # press "Add password" button
     # "Search Passwords" is not found by OCR, probably due to too low contrast.
