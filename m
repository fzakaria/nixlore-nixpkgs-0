From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] gnuradio: move libad9361 from gr-pdu to gr-iio
Date: Wed, 07 Oct 2026 13:45:26 +0000
Message-ID: <571327.patch.b3a8f658afc2@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/b3a8f658afc20773a53673eeb01a57ede742e418
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 1794554a9aa7dccc6a1b42b50402cb88c10c1d7d, `libiio` and `libad9361`
were attached to `gr-pdu` by mistake. `gr-pdu` never used either of
them. `libad9361` is a sub-component of `gr-iio`:

https://github.com/gnuradio/gnuradio/commit/6975657efcfe691e2350ad4bfa8f7026bbd9efa2
---
 pkgs/applications/radio/gnuradio/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index edb0f432bffe..3b04c466c0b4 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -170,15 +170,12 @@ let
     };
     gr-pdu = {
       cmakeEnableFlag = "GR_PDU";
-      runtime = [
-        libiio
-        libad9361
-      ];
     };
     gr-iio = {
       cmakeEnableFlag = "GR_IIO";
       runtime = [
         libiio
+        libad9361
       ];
     };
     common-precompiled-headers = {
