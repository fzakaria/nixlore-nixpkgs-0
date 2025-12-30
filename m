From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mobilizon: fix fast_html dependency building
Date: Tue, 30 Dec 2025 05:17:30 +0000
Message-ID: <475224.patch.9cbc309fb9fd@nixpkgs.nixlore.dev>
In-Reply-To: <475224@nixpkgs.nixlore.dev>
References: <475224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475224/commits/9cbc309fb9fdc60e3773c0417c43600a363ec05e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mobilizon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index 3785f84246df..ecc7b6bcd336 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -40,6 +40,7 @@ mixRelease rec {
       // {
         fast_html = prev.fast_html.override {
           nativeBuildInputs = [ cmake ];
+          dontUseCmakeConfigure = true;
         };
         ex_cldr = prev.ex_cldr.overrideAttrs (old: {
           # We have to use the GitHub sources, as it otherwise tries to download
