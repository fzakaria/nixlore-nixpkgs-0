From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node2nix: Prefer util-linux over removed utillinux alias
Date: Fri, 31 Oct 2025 00:25:13 +0000
Message-ID: <457128.patch.eb8fd9e9beb2@nixpkgs.nixlore.dev>
In-Reply-To: <457128@nixpkgs.nixlore.dev>
References: <457128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457128/commits/eb8fd9e9beb2f4d6c7f573b212d99d62ae22ca43
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/node-packages/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 805f464bd465..11de513ca79e 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -147,6 +147,11 @@ final: prev: {
             url = "https://github.com/svanderburg/node2nix/commit/31c308bba5f39ea0105f66b9f40dbe57fed7a292.patch";
             hash = "sha256-DdNRteonMvyffPh0uo0lUbsohKYnyqv0QcD9vjN6aXE=";
           })
+          # Prefer util-linux over removed utillinux alias - PR svanderburg/node2nix#336
+          (fetchpatch {
+            url = "https://github.com/svanderburg/node2nix/commit/ef5dc43e15d13129a9ddf6164c7bc2800a25792e.patch";
+            hash = "sha256-ByIA0oQmEfb4PyVwGEtrR3NzWiy1YCn1FPdSKNDkNCw=";
+          })
         ];
       in
       ''
