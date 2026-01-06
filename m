From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] diffoscope: override sqlalchemy to unbreak dataset
Date: Tue, 06 Jan 2026 21:52:05 +0000
Message-ID: <477562.patch.6ffe711a135b@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562/commits/6ffe711a135bdc9f65d18560958cf1d002051a80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index c3b3324d098b..3fe649e98b41 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -84,6 +84,8 @@ let
   python = python3.override {
     self = python;
     packageOverrides = final: prev: {
+      # version 2 breaks dataset and thus androguard
+      sqlalchemy = prev.sqlalchemy_1_4;
       # version 4 or newer would log the following error but tests currently don't fail because radare2 is disabled
       # ValueError: argument TNULL is not a TLSH hex string
       tlsh = prev.tlsh.overridePythonAttrs (
